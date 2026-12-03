function enc() {
    if (( $# != 2 )); then
        printf '%s\n' 'Usage: enc <payload> <key>' >&2
        return 2
    fi

    php -r '
        $payload = $argv[1];
        $key = $argv[2];
        try {
            $iv = openssl_random_pseudo_bytes(12);
            $aad = hash("sha512", $iv, true);
            $tag = null;
            $cipher = openssl_encrypt($payload, "2.16.840.1.101.3.4.1.46", $key, OPENSSL_RAW_DATA, $iv, $tag, $aad);
            if (strlen($cipher) > 0) {
                echo strtoupper(bin2hex($iv . $tag . $cipher)), "\n";
            } else {
                exit(1);
            }
        } catch (Throwable) {
            exit(1);
        }
    ' -- "$1" "$2" || {
        printf '%s\n' 'Encryption failed' >&2
        return 1
    }
}

function dec() {
    if (( $# != 2 )); then
        printf '%s\n' 'Usage: dec <cipher> <key>' >&2
        return 2
    fi

    php -r '
        $cipher = $argv[1];
        $key = $argv[2];
        try {
            $cipher = hex2bin($cipher);
            if ($cipher === false || strlen($cipher) < 28) {
                exit(1);
            }
            $iv = substr($cipher, 0, 12);
            $tag = substr($cipher, 12, 16);
            $cipher = substr($cipher, 28);
            $aad = hash("sha512", $iv, true);
            $data = openssl_decrypt($cipher, "2.16.840.1.101.3.4.1.46", $key, OPENSSL_RAW_DATA, $iv, $tag, $aad);
            if (is_string($data)) {
                echo $data, "\n";
            } else {
                exit(1);
            }
        } catch (Throwable) {
            exit(1);
        }
    ' -- "$1" "$2" || {
        printf '%s\n' 'Decryption failed' >&2
        return 1
    }
}
