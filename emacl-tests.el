;;; emacl-tests.el --- Test definitions for emacl  -*- lexical-binding: t; -*-

;; Copyright (C) 2019  Naoya Yamashita

;; Author: Naoya Yamashita <conao3@gmail.com>
;; URL: https://github.com/conao3/emacl.el

;; This program is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <http://www.gnu.org/licenses/>.

;;; Commentary:

;; Test definitions for `emacl'.


;;; Code:

(require 'cort)
(require 'emacl)

(cort-deftest emacl-loads-without-async-await
  '((:eq (featurep 'async-await) nil)))

(cort-deftest emacl-registers-custom-group
  '((:equal (assq 'emacl (get 'convenience 'custom-group))
            '(emacl custom-group))))

;;; emacl-tests.el ends here
