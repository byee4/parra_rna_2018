#!/bin/bash

plot_density \
--ipbam inputs/244_01_U2AF1.merged.r2.bam \
--inputbam inputs/244_INPUT_ATTCAGAA-ATAGAGGC_L005_R1.unassigned.adapterTrim.round2.rmRep.rmDup.sorted.r2.bam \
--output outputs/244_01_U2AF1.svg \
--event se \
--annotations \
inputs/CE_D9.intersection_merged.novel.hg19.bed12 \
inputs/CE_D16.intersection_merged.novel.hg19.bed12 \
inputs/CE_D9.intersection_merged.annotated.hg19.bed12 \
inputs/K562_native_cassette_exons \
inputs/CE_D16.intersection_merged.annotated.hg19.bed12 \
inputs/CE_D16.retained_introns_no_cassettes.hg19.fake_exons.bed \
--annotation_type \
bed12 \
bed12 \
bed12 \
eric \
bed12 \
bed12 \
--normalization_level 1 \
--testnums 0 1 \
--bgnum 3 \
--sigtest zscore