to run generate-certs.sh
docker run --rm -it \                                              
  --user "$(id -u):$(id -g)" \
  --volume "${PWD}:/tmp/step-ca/" \
  --workdir "/tmp/step-ca/" \
  --entrypoint "/tmp/step-ca/generate-certs.sh" \
  smallstep/step-ca
