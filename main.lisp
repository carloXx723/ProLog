(defun divide-recursivo-simple (dividendo divisor)
  "Calcula el cociente de la división de dos enteros positivos usando recursividad."
  
  ;; --- Caso Base ---
  ;; Si el dividendo es menor que el divisor,
  ;; ya no podemos restar más. El resultado es 0.
  (if (< dividendo divisor)
      0
      
      ;; --- Caso Recursivo ---
      ;; Si el dividendo es mayor o igual,
      ;; contamos '1' (por la resta que estamos a punto de hacer)
      ;; y le sumamos el resultado de dividir el *resto*.
      (+ 1 (divide-recursivo-simple (- dividendo divisor) divisor))
  ))
