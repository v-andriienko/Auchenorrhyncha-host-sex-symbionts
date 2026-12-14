# Host sex shapes true hoppers' symbiont abundance but rarely occurrence

This repository contains the scripts and data used in the manuscript "Host sex shapes true hoppers' symbiont abundance but rarely occurrence".

A copy of the supplementary materials is available in the Figshare repository: https://doi.org/10.6084/m9.figshare.c.8904538
Raw amplicon reads: NCBI SRA, BioProject PRJNA1547332 (additional BioProjects are listed in the manuscript).

Repository contents:
  Supplementary_materials - Supplementary Methods, figures, tables (one Excel file per table), and data files (same files as on Figshare)
  HMSC_analysis - Hierarchical Modelling of Species Communities: scripts, input data and full results for each host species
  Host_phylogeny - Host COI sequences, alignment, partition and constraint files and the IQ-TREE output used for the host tree (Fig. 2)
      COI_16species_final_v2.fasta - COI sequences, one per host species (sample ID in the name)
      COI_16sp_v2_species.aln - alignment with species names, codon_partitions.nex - codon-position partitions
      constraint_superfam_typhloc.nwk - topological constraint (Cercopoidea, Membracoidea, Typhlocybinae)
      COI_16sp_v2_superfam.treefile / _rooted.treefile - ML tree (SH-aLRT/UFBoot support), rooted on Stenocranus minutus
      COI_16sp_v2_superfam.iqtree / .log - IQ-TREE 3 report and log; command:
        iqtree3 -s COI_16sp_v2_species.aln -p codon_partitions.nex -m MFP+MERGE -g constraint_superfam_typhloc.nwk -B 1000 -alrt 1000 -T AUTO --prefix COI_16sp_v2_superfam
  Metadata - One row per insect (NCBI BioSample accessions are in Table S1, Supplementary_materials)

Bioinformatic processing:
  Raw reads were processed with the workflow and scripts described in Nowak et al. 2025 (https://github.com/KarolHub/Phorid-Microbiota).

Supplementary_materials:
  Supplementary_Methods.pdf - PDF with Supplementary Methods: DNA extraction and amplicon library preparation, sequence processing, and decontamination and filtering of the 16S rRNA dataset, including control-based decontamination, manual curation, and host-specific filters for the ancestral nutritional symbionts.
  Supplementary_Figure_S1.pdf - Figure S1: 16S rRNA V4 decontamination summary.
  Supplementary_Figure_S2.pdf - Figure S2: Prevalence and mean relative abundance of individual bacterial ASVs by host sex across 16 Auchenorrhyncha species, grouped into three symbiont categories and nested by parent OTU.
  Supplementary_Figure_S3.pdf - Figure S3: Female–male effect sizes for community diversity across 16 Auchenorrhyncha species, shown for (A) Shannon diversity and (B) Simpson diversity.
  Supplementary_Figure_S4.pdf - Figure S4: Female:male ratios of total absolute bacterial abundance per population across 16 Auchenorrhyncha species.
  Supplementary_Figure_S5.pdf - Figure S5: Variance partitioning of symbiont occurrence and abundance across 16 Auchenorrhyncha host species.
  Table_S1_Specimens.xlsx - Table S1: Specimens analysed: collection data, host identity, parasitoids, sequencing depth and bacterial load
  Table_S2_Primers_and_PCR.xlsx - Table S2: PCR primers, adapters, reaction setup and cycling conditions
  Table_S3_Host_species_sampling.xlsx - Table S3: Host species: sampling and COI barcode diversity
  Table_S4_OTU_prevalence_by_sex.xlsx - Table S4: Prevalence and relative abundance of bacterial OTUs by host species and sex
  Table_S5_ASV_prevalence_by_sex.xlsx - Table S5: Prevalence and relative abundance of bacterial ASVs (zOTUs) by host species and sex
  Table_S6_Diversity_and_composition_by_sex.xlsx - Table S6: Alpha diversity and community composition of bacterial communities in females and males
  Table_S7_Bacterial_load_and_dry_mass_by_sex.xlsx - Table S7: Total bacterial load and dry body mass in females and males
  Table_S8_Symbiont_abundance_by_sex.xlsx - Table S8: Absolute abundance of symbionts in females and males
  Table_S9_HMSC_models.xlsx - Table S9: HMSC models: specification, convergence and variance partitioning
  Table_S10_HMSC_results.xlsx - Table S10: HMSC results per bacterial OTU: sex effects, model fit and variance partitioning
  File_S1_16SV4_zOTU_reads.zip - Supplementary File S1 (Excel, zipped). 16S rRNA V4 zOTU read counts per insect (decontaminated). Read counts of each bacterial zOTU (rows) in each of the 1,667 insects (columns), after removal of contaminants, with OTU assignment, taxonomy, sequence and total reads.
  File_S2_16SV4_zOTU_absolute_abundance.zip - Supplementary File S2 (Excel, zipped). 16S rRNA V4 zOTU absolute abundance per insect. Estimated absolute abundance of each bacterial zOTU per insect (spike-in-normalised 16S rRNA gene copies per insect), 1,667 insects.
  File_S3_16SV1V2_zOTU_reads.zip - Supplementary File S3 (Excel, zipped). 16S rRNA V1-V2 zOTU read counts per insect (decontaminated). As File S1 for the V1-V2 region; 1,545 insects. Insects without V1-V2 reads after decontamination are not included.
  File_S4_ITS1_zOTU_reads.zip - Supplementary File S4 (Excel, zipped). Fungal ITS1 zOTU read counts per insect (decontaminated). Read counts of fungal ITS1 zOTUs; 1,460 insects. Insects without ITS1 reads after decontamination are not included.
  File_S5_ITS2_zOTU_reads.zip - Supplementary File S5 (Excel, zipped). Fungal ITS2 zOTU read counts per insect (decontaminated). Read counts of fungal ITS2 zOTUs; 1,650 insects. Insects without ITS2 reads after decontamination are not included.
  File_S6_nuSSU_V7V8_zOTU_reads.zip - Supplementary File S6 (Excel, zipped). Nuclear SSU V7-V8 zOTU read counts per insect (decontaminated). Read counts of eukaryotic nuclear SSU (18S) V7-V8 zOTUs; 1,407 insects. Insects without nuSSU reads after decontamination are not included.

HMSC_analysis/<host species>:
  S1_define_models.R ... S6_show_parameter_estimates.R - define, fit, check convergence, compute and show model fit and parameter estimates (run_hmsc_pipeline.R runs S1-S6)
  data/ - input table for the host species
  results/ - full output: Beta and Omega estimates, variance partitioning, MCMC convergence and model fit
  (fitted model objects are not included because of their size; they can be regenerated with S2_fit_models.R)
