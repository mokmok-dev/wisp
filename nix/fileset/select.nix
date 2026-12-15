{ lib }:
{
  byName = names: lib.fileset.fileFilter (file: lib.elem file.name (lib.toList names));

  byExt = ext: lib.fileset.fileFilter (file: file.hasExt ext);
}
