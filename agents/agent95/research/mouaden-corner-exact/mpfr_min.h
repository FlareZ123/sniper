#pragma once
#include <gmp.h>
// ABI of MPFR 4.x on GNU/Linux; official mpfr.h used when installed.
extern "C" {
typedef long mpfr_prec_t;
typedef long mpfr_exp_t;
typedef int mpfr_sign_t;
typedef enum { MPFR_RNDN=0, MPFR_RNDZ, MPFR_RNDU, MPFR_RNDD, MPFR_RNDA, MPFR_RNDF } mpfr_rnd_t;
typedef struct { mpfr_prec_t _mpfr_prec; mpfr_sign_t _mpfr_sign; mpfr_exp_t _mpfr_exp; mp_limb_t* _mpfr_d; } __mpfr_struct;
typedef __mpfr_struct mpfr_t[1]; typedef __mpfr_struct* mpfr_ptr; typedef const __mpfr_struct* mpfr_srcptr;
void mpfr_init2(mpfr_ptr, mpfr_prec_t); void mpfr_clear(mpfr_ptr); void mpfr_swap(mpfr_ptr,mpfr_ptr);
int mpfr_set(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_set_si(mpfr_ptr,long,mpfr_rnd_t); int mpfr_set_ui(mpfr_ptr,unsigned long,mpfr_rnd_t); int mpfr_set_z(mpfr_ptr,mpz_srcptr,mpfr_rnd_t); int mpfr_set_q(mpfr_ptr,mpq_srcptr,mpfr_rnd_t); int mpfr_set_ld(mpfr_ptr,long double,mpfr_rnd_t);
int mpfr_add(mpfr_ptr,mpfr_srcptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_sub(mpfr_ptr,mpfr_srcptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_mul(mpfr_ptr,mpfr_srcptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_div(mpfr_ptr,mpfr_srcptr,mpfr_srcptr,mpfr_rnd_t);
int mpfr_mul_si(mpfr_ptr,mpfr_srcptr,long,mpfr_rnd_t); int mpfr_mul_z(mpfr_ptr,mpfr_srcptr,mpz_srcptr,mpfr_rnd_t); int mpfr_div_ui(mpfr_ptr,mpfr_srcptr,unsigned long,mpfr_rnd_t); int mpfr_neg(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_abs(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);
int mpfr_cmp(mpfr_srcptr,mpfr_srcptr); int mpfr_cmp_si(mpfr_srcptr,long); long double mpfr_get_ld(mpfr_srcptr,mpfr_rnd_t);
int mpfr_exp(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_log(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_cos(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_const_pi(mpfr_ptr,mpfr_rnd_t); int mpfr_zeta_ui(mpfr_ptr,unsigned long,mpfr_rnd_t);
int mpfr_mul_2si(mpfr_ptr,mpfr_srcptr,long,mpfr_rnd_t);
}
