


# rosbags.nix

{ lib, fetchFromGitLab, python312Packages }:

python312Packages.buildPythonPackage rec {
  pname = "rosbags";
  version = "0.10.10";

  src = fetchFromGitLab {
    owner = "ternaris";
    repo = "rosbags";
    rev = "refs/tags/v${version}";
    sha256 = "sha256-Nn0jXveCyH+dJpI53CkPdUI8jzuaEGmVOR+KGdYUC68=";
  };

  format = "pyproject";

  nativeBuildInputs = with python312Packages; [ setuptools wheel ];

  propagatedBuildInputs = with python312Packages; [
    lz4
    numpy
    zstandard
    ruamel-yaml
  ];

  doCheck = false;

  meta = with lib; {
    homepage = "https://gitlab.com/ternaris/rosbags";
    description = "Pure Python library for reading and writing ROS bag files";
    license = licenses.asl20;
  };
}



