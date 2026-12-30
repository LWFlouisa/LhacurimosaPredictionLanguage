#| ################################################################### |#
#|                          Prediction Transpilation                   |#
#| ################################################################### |#
(defun bpr ( a1 a2 b1 b2 c1 c2 )
  (format t "(bytepre ")

  (format t a1)

  (format t " ")

  (format t a2)

  (format t " ")

  (format t b1)

  (format t " ")

  (format t b2)

  (format t " ")

  (format t c1)

  (format t " ")

  (format t c2)

  (format t ")
")
)

(defun dms ( value )
  (format t "(dms ")

  (format t "~a" value)

  (format t ")")
)

#| ################################################################### |#
#|                             Mathematical                            |#
#| ################################################################### |#
(defun add (fn sn)
  (+ fn sn)
)

(defun sub (fn sn)
  (- fn sn)
)

(defun mul (fn sn)
  (* fn sn)
)

(defun div (fn sn)
  (/ fn sn)
)

(defun gcb (byte_size)
  (* byte_size 2)
)

(defun gcc (byte_size channel_count)
  (* (* byte_size 2) channel_count )
)

#| ################################################################### |#
#|                            Mathing Bytecode                         |#
#| ################################################################### |#
#| This type of math only supports numbers -9 to 9, and you simply add |#
#| more numbers to the stack that you want to add or subtract to.      |#
#| ################################################################### |#
(defun nombre (fn sn)
  (format t "iccran")
  (format t "~a" fn)
  (format t "~a" sn)
  (format t "ienc")
  (format t "iccran")
)

(defun nombrelg (fn sn)
  (format t "iccran")
  (format t "~a" fn)
  (format t "~a" sn)
  (format t "ienclg")
  (format t "iccran")
)

#| ################################################################### |#
#|                                 MPX                                 |#
#| ################################################################### |#
(defun enc ( phoneme1 phoneme2 phoneme3 )
  (format t "sccran")
  (format t phoneme1)
  (format t phoneme2)
  (format t phoneme3)
  (format t "senc")
  (format t "sccran")
)

(defun enclg ( phoneme1 phoneme2 phoneme3 )
  (format t "sccran")
  (format t phoneme1)
  (format t phoneme2)
  (format t phoneme3)
  (format t "senclg")
  (format t "sccran")
)

(defun mpxlg ( phoneme1 phoneme2 phoneme3 )
  (format t "sccran")
  (format t phoneme1)
  (format t phoneme2)
  (format t phoneme3)
  (format t "mpxlg")
  (format t "sccran")
)

(defun mpx ( phoneme1 phoneme2 phoneme3 )
  (format t "sccran")
  (format t phoneme1)
  (format t phoneme2)
  (format t phoneme3)
  (format t "mpx")
  (format t "sccran")
)

(defun mpxlg ( phoneme1 phoneme2 phoneme3 )
  (format t "sccran")
  (format t phoneme1)
  (format t phoneme2)
  (format t phoneme3)
  (format t "mpxlg")
  (format t "sccran")
)
