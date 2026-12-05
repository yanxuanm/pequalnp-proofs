import PEqualNP.Defs

namespace PEqualNP.Outside.L_meta_147588_aux

open PEqualNP.CircuitLowerBounds PEqualNP.MetaComplexity

def witness : Circuit :=
  ⟨[⟨.or, [0, 2]⟩, ⟨.or, [6, 4]⟩, ⟨.not, [0]⟩, ⟨.and, [8, 7]⟩, ⟨.and, [9, 1]⟩], 10⟩

theorem witness_fits : FanInTwo witness := by
  simp [FanInTwo, witness]

theorem witness_eval : ∀ x : Fin 6 → Bool,
    witness.eval (List.ofFn x) = (4919127337762832448 : ℕ).testBit (tableIndex x) := by
  decide

end PEqualNP.Outside.L_meta_147588_aux

theorem PEqualNP.Outside.L_meta_147588 : (PEqualNP.MetaComplexity.HasCircuitSize 6 (fun x : Fin 6 → Bool => (4919127337762832448 : ℕ).testBit (PEqualNP.MetaComplexity.tableIndex x)) 5) :=
  ⟨PEqualNP.Outside.L_meta_147588_aux.witness,
   PEqualNP.Outside.L_meta_147588_aux.witness_fits,
   by decide,
   PEqualNP.Outside.L_meta_147588_aux.witness_eval⟩
