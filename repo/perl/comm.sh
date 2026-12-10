#!/bin/sh
s1=1; s2=1; s3=1
while [ $# -gt 0 ]; do
    case "$1" in
        -*)
            case "$1" in *1*) s1=0 ;; esac
            case "$1" in *2*) s2=0 ;; esac
            case "$1" in *3*) s3=0 ;; esac
            shift
            ;;
        *) break ;;
    esac
done

awk -v s1="$s1" -v s2="$s2" -v s3="$s3" '
BEGIN {
    f1 = ARGV[1]; f2 = ARGV[2]; ARGC = 1
    has1 = (getline l1 < f1) > 0
    has2 = (getline l2 < f2) > 0
    while (has1 && has2) {
        if (l1 == l2) {
            if (s3) print (s1 ? "\t" : "") (s2 ? "\t" : "") l1
            has1 = (getline l1 < f1) > 0
            has2 = (getline l2 < f2) > 0
        } else if (l1 < l2) {
            if (s1) print l1
            has1 = (getline l1 < f1) > 0
        } else {
            if (s2) print (s1 ? "\t" : "") l2
            has2 = (getline l2 < f2) > 0
        }
    }
    while (has1) { if (s1) print l1; has1 = (getline l1 < f1) > 0 }
    while (has2) { if (s2) print (s1 ? "\t" : "") l2; has2 = (getline l2 < f2) > 0 }
}
' "$1" "$2"
