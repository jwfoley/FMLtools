#! /bin/bash

# edit the hardcoded options in this script as needed
# usage: count_fml_hits.sh file1.cram file2.cram ...

sam_flags='-q 10 -F 0x4 -F 0x100 -F 0x200 -F 0x800' # use samtools view to pre-filter, faster than letting python do it. also filter MAPQ
wobble=1
motif_bed="~/genome/chm13/chm13_CGNR.bed.zst" # assumed to be zstd-compressed

parallel "samtools view -u $sam_flags {} | python3 -OO ~/FMLtools/count_fml_hits.py -q -w $wobble <(zstdcat $motif_bed) 2> {/.}.$motif.MAPQ$min_mapq.wobble$wobble.log | zstd > {/.}.$motif.bed.zst" ::: "$@"

