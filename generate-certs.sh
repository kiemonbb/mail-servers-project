#!/bin/sh
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

generate_certs() {
    hostname="$1"
    base_domain="$2"
    outdir="${PROJECT_DIR}/$3"

    mkdir -p "${outdir}/demoCA"

    step certificate create "${base_domain} Root CA" \
        "${outdir}/demoCA/cacert.pem" "${outdir}/demoCA/cakey.pem" \
        --no-password --insecure --profile root-ca \
        --not-before "2021-01-01T00:00:00+00:00" \
        --not-after  "2031-01-01T00:00:00+00:00" \
        --san "${base_domain}" --san "${hostname}" \
        --kty RSA --size 2048

    step certificate create "${base_domain} Leaf" \
        "${outdir}/${hostname}-cert.pem" "${outdir}/${hostname}-key.pem" \
        --no-password --insecure --profile leaf \
        --ca "${outdir}/demoCA/cacert.pem" \
        --ca-key "${outdir}/demoCA/cakey.pem" \
        --not-before "2021-01-01T00:00:00+00:00" \
        --not-after  "2031-01-01T00:00:00+00:00" \
        --san "${base_domain}" --san "${hostname}" \
        --kty RSA --size 2048
}

generate_certs "mail.firm.test"       "firm.test"       "firm/config/ssl"
generate_certs "mail.department.test" "department.test" "department/config/ssl"

chmod 0640 firm/config/ssl/*-key.pem department/config/ssl/*-key.pem
chmod 0644 firm/config/ssl/*-cert.pem department/config/ssl/*-cert.pem \
           firm/config/ssl/demoCA/cacert.pem department/config/ssl/demoCA/cacert.pem
