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
#|                           Grammar Patterns                          |#
#| ################################################################### |#
(defun osv (o s v)
  (format t "(osv ")

  (format t o)

  (format t " ")

  (format t s)

  (format t " ")

  (format t v)
)

(defun sov (s o v)
  (format t "(sov ")

  (format t s)

  (format t " ")

  (format t o)

  (format t " ")

  (format t v)

  (format t ")")
)

(defun vos (v o s)
  (format t "(vos ")

  (format t v)

  (format t " ")

  (format t o)

  (format t " ")

  (format t s)

  (format t ")")
)

(defun vos (v s o)
  (format t "(vso ")

  (format t v)

  (format t " ")

  (format t s)

  (format t " ")

  (format t o)

  (format t ")")
)

#| ################################################################### |#
#|                             List Types                              |#
#| ################################################################### |#
(defun posv (o s v)
  (format t "(pgramo ")

  (format t o)

  (format t " ")

  (format t s)

  (format t " ")

  (format t v)
)

(defun psov (s o v)
  (format t "(pgrams ")

  (format t s)

  (format t " ")

  (format t o)

  (format t " ")

  (format t v)

  (format t ")")
)

(defun pvos (v o s)
  (format t "(pgramv ")

  (format t v)

  (format t " ")

  (format t o)

  (format t " ")

  (format t s)

  (format t ")")
)

(defun nosv (o s v)
  (format t "(ntupeo ")

  (format t o)

  (format t " ")

  (format t s)

  (format t " ")

  (format t v)
)

(defun nsov (s o v)
  (format t "(ntupes ")

  (format t s)

  (format t " ")

  (format t o)

  (format t " ")

  (format t v)

  (format t ")")
)

(defun nvos (v o s)
  (format t "(ntupev ")

  (format t v)

  (format t " ")

  (format t o)

  (format t " ")

  (format t s)

  (format t ")")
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

(defun mpxlg ( phoneme1 phoneme2 phoneme3 )
  (format t "sccran")
  (format t phoneme1)
  (format t phoneme2)
  (format t phoneme3)
  (format t "mpxlg")
  (format t "sccran")
)
