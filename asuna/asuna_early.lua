-- This file contains Asuna-specific changes.
-- This file is loaded early, after the `farming` table is defined.
-- Configurations should go here.

print("[farming] Begin Asuna-specific early changes...")

-- This marks the presence of asuna-specific changes.
farming.asuna = {}

-- Replaces invocations of core.register_decoration in crops/*.lua
-- This no-op function will disable the existing invocations.
-- We will register the decorations in the Asuna-specific way.
function farming.asuna.noop_register_decoration(...)
    -- Do nothing.
end

print("[farming] End Asuna-specific early changes.")
