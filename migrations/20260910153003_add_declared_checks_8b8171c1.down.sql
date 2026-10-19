-- Down: drop the declared rule constraints for tax module
ALTER TABLE IF EXISTS tax.withholding_categories DROP CONSTRAINT IF EXISTS ck_withholding_categories_threshold_amou_0ed190b8__non_negative;
ALTER TABLE IF EXISTS tax.withholding_categories DROP CONSTRAINT IF EXISTS ck_withholding_categories_rate_non_negative__non_negative;
ALTER TABLE IF EXISTS tax.withholding_categories DROP CONSTRAINT IF EXISTS ck_withholding_categories_name_max_length__max_length;
ALTER TABLE IF EXISTS tax.withholding_categories DROP CONSTRAINT IF EXISTS ck_withholding_categories_name_required__required;
ALTER TABLE IF EXISTS tax.withholding_categories DROP CONSTRAINT IF EXISTS ck_withholding_categories_code_max_length__max_length;
ALTER TABLE IF EXISTS tax.withholding_categories DROP CONSTRAINT IF EXISTS ck_withholding_categories_code_required__required;
ALTER TABLE IF EXISTS tax.tax_template_rows DROP CONSTRAINT IF EXISTS ck_tax_template_rows_description_max_length__max_length;
ALTER TABLE IF EXISTS tax.tax_template_rows DROP CONSTRAINT IF EXISTS ck_tax_template_rows_rate_non_negative__non_negative;
ALTER TABLE IF EXISTS tax.tax_template_rows DROP CONSTRAINT IF EXISTS ck_tax_template_rows_template_id_required__required;
ALTER TABLE IF EXISTS tax.tax_templates DROP CONSTRAINT IF EXISTS ck_tax_templates_name_max_length__max_length;
ALTER TABLE IF EXISTS tax.tax_templates DROP CONSTRAINT IF EXISTS ck_tax_templates_name_required__required;
ALTER TABLE IF EXISTS tax.tax_templates DROP CONSTRAINT IF EXISTS ck_tax_templates_code_max_length__max_length;
ALTER TABLE IF EXISTS tax.tax_templates DROP CONSTRAINT IF EXISTS ck_tax_templates_code_required__required;
ALTER TABLE IF EXISTS tax.tax_repartition_lines DROP CONSTRAINT IF EXISTS ck_tax_repartition_lines_description_max_length__max_length;
ALTER TABLE IF EXISTS tax.tax_repartition_lines DROP CONSTRAINT IF EXISTS ck_tax_repartition_lines_factor_percent__6d4a15a0__non_negative;
ALTER TABLE IF EXISTS tax.tax_repartition_lines DROP CONSTRAINT IF EXISTS ck_tax_repartition_lines_template_id_required__required;
ALTER TABLE IF EXISTS tax.tax_tags DROP CONSTRAINT IF EXISTS ck_tax_tags_name_max_length__max_length;
ALTER TABLE IF EXISTS tax.tax_tags DROP CONSTRAINT IF EXISTS ck_tax_tags_name_required__required;
ALTER TABLE IF EXISTS tax.tax_tags DROP CONSTRAINT IF EXISTS ck_tax_tags_code_max_length__max_length;
ALTER TABLE IF EXISTS tax.tax_tags DROP CONSTRAINT IF EXISTS ck_tax_tags_code_required__required;
ALTER TABLE IF EXISTS tax.tax_filing_periods DROP CONSTRAINT IF EXISTS ck_tax_filing_periods_next_sequence_non_negative__non_negative;
ALTER TABLE IF EXISTS tax.tax_filing_periods DROP CONSTRAINT IF EXISTS ck_tax_filing_periods_taxpayer_segment_max_length__max_length;
ALTER TABLE IF EXISTS tax.tax_filing_periods DROP CONSTRAINT IF EXISTS ck_tax_filing_periods_npwp_max_length__max_length;
ALTER TABLE IF EXISTS tax.efaktur_documents DROP CONSTRAINT IF EXISTS ck_efaktur_documents_sequence_non_negative__non_negative;
ALTER TABLE IF EXISTS tax.efaktur_documents DROP CONSTRAINT IF EXISTS ck_efaktur_documents_taxpayer_segment_max_length__max_length;
ALTER TABLE IF EXISTS tax.efaktur_documents DROP CONSTRAINT IF EXISTS ck_efaktur_documents_taxpayer_segment_required__required;
ALTER TABLE IF EXISTS tax.efaktur_documents DROP CONSTRAINT IF EXISTS ck_efaktur_documents_transaction_code_max_length__max_length;
ALTER TABLE IF EXISTS tax.efaktur_documents DROP CONSTRAINT IF EXISTS ck_efaktur_documents_transaction_code_required__required;
ALTER TABLE IF EXISTS tax.efaktur_documents DROP CONSTRAINT IF EXISTS ck_efaktur_documents_number_max_length__max_length;
ALTER TABLE IF EXISTS tax.efaktur_documents DROP CONSTRAINT IF EXISTS ck_efaktur_documents_number_required__required;
ALTER TABLE IF EXISTS tax.efaktur_documents DROP CONSTRAINT IF EXISTS ck_efaktur_documents_tax_transaction_id_required__required;
ALTER TABLE IF EXISTS tax.tax_transactions DROP CONSTRAINT IF EXISTS ck_tax_transactions_currency_max_length__max_length;
ALTER TABLE IF EXISTS tax.tax_transactions DROP CONSTRAINT IF EXISTS ck_tax_transactions_taxable_base_non_negative__non_negative;
ALTER TABLE IF EXISTS tax.tax_transactions DROP CONSTRAINT IF EXISTS ck_tax_transactions_invoice_ref_required__required;
DO $$
BEGIN
    IF to_regclass('tax.uq_tax_transactions_invoice_kind__unique') IS NOT NULL AND to_regclass('tax.idx_tax_transactions_invoice_ref_invoice_kind') IS NULL THEN
        ALTER INDEX tax.uq_tax_transactions_invoice_kind__unique RENAME TO idx_tax_transactions_invoice_ref_invoice_kind;
    END IF;
END $$;

ALTER TABLE IF EXISTS tax.tax_categories DROP CONSTRAINT IF EXISTS ck_tax_categories_name_max_length__max_length;
ALTER TABLE IF EXISTS tax.tax_categories DROP CONSTRAINT IF EXISTS ck_tax_categories_name_required__required;
ALTER TABLE IF EXISTS tax.tax_categories DROP CONSTRAINT IF EXISTS ck_tax_categories_code_max_length__max_length;
ALTER TABLE IF EXISTS tax.tax_categories DROP CONSTRAINT IF EXISTS ck_tax_categories_code_required__required;
