(* ::Package:: *)

(* ::Title:: *)
(*3D Lorentz Transformation*)


(* ::Abstract:: *)
(*This is a simple function to calculate Lorentz Transformation when two coordinate systems do not necessarily align. *)
(*The formulas are from text books, and also available on: https://en.wikipedia.org/wiki/Lorentz_transformation*)


\[Beta][v_] := v / c


\[Gamma][v_] := 1/Sqrt[1-\[Beta][v] . \[Beta][v]]


g[v_, i_, j_] := Piecewise[{
  {Inactive[\[Gamma]][v], i == 0 && j == 0},
  {-\[Beta][v[[j]]] Inactive[\[Gamma]][v], i == 0 && j != 0},
  {-\[Beta][v[[i]]] Inactive[\[Gamma]][v], j == 0 && i != 0},
  {Inactive[\[Gamma]][v]^2/(1+Inactive[\[Gamma]][v])\[Beta][v[[i]]]\[Beta][v[[j]]] + KroneckerDelta[i, j], True}
  }]


\[CapitalLambda][v_] := Table[g[v, i, j], {i, 0, 3}, {j, 0, 3}]


(* ::Subsubsection:: *)
(*1 D Lorentz Transformation*)


\[CapitalLambda][{Subscript[v, x], 0, 0}] /. Inactive[\[Gamma]][{Subscript[v, x], 0, 0}] -> Inactive[\[Gamma]][Subscript[v, x]] // MatrixForm  // Style[#, FontSize -> 20] &


(* ::Subsubsection:: *)
(*3D Lorentz Transformation*)


\[CapitalLambda][Array[Subscript[v, #] &, 3]] /. Inactive[\[Gamma]][Array[Subscript[v, #] &, 3]] -> Inactive[\[Gamma]][v] // MatrixForm  // Style[#, FontSize -> 20] &
