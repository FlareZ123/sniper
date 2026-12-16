/* Direct finite-field quotient-incidence verification, independent of the
   determinant-image table. Compile -O3 -march=native -std=c++17 -DPRIME=5.
   Arguments: raw cubic pair codes, file of positive (P,R,lower f code). */
#define main rational_fourth_unused_main
#include "rational_fourth.cpp"
#undef main
#ifndef QUAD_LOW
#define QUAD_LOW 1
#define QUAD_HIGH (Q*Q)
#endif
constexpr L MASK=(1ull<<44)-1;L red[Q];
L mx(L a){return add((a<<4)&MASK,red[a>>40]);}
L fm(L a,L b){L z=0;for(int i=10;i>=0;i--){z=mx(z);int s=b>>(4*i)&15;if(s)z=add(z,sc(a,s));}return z;}
L pw(L a,U n){L z=1;while(n){if(n&1)z=fm(z,a);a=fm(a,a);n>>=1;}return z;}
L invf(L a){assert(a);L b=pw(a,qp(11)-2);assert(fm(a,b)==1);return b;}
set<L> fq(const vector<L>&a,const vector<L>&b){set<L> r;auto av=pts(a),bv=pts(b);for(L v:bv){L z=invf(v);for(L u:av)r.insert(monic(fm(u,z)));}return r;}
L project(L x,const vector<L>&b){for(int j=(int)b.size()-1;j>=0;j--)x=sub(x,sc(b[j],(x>>(4*deg(b[j])))&15));return x;}
set<L> ext(const vector<L>&W,L c){set<L> out;vector<L>C=basis({1,c});for(L v:pts(C)){L vp=v==C[0]?C[1]:C[0];L s=fm(vp,invf(v));for(L w:pts(W)){L x=project(fm(w,s),W);assert(x);out.insert(monic(x));}}return out;}
void check(U p,U r,U f,U c0,U c1){L mod=pack(f);for(int a=0;a<Q;a++){int z=1;for(int i=10;i>=0;i--)z=(z*a+(mod>>(4*i)&15))%Q;assert(z);}for(int i=0;i<Q;i++)red[i]=sc(mod,(Q-i)%Q);assert(pw(16,qp(11))==16);L a=16,b=fm(pack(QUAD_HIGH),invf(pack(QUAD_LOW))),c=fm(pack(c1),invf(pack(c0))),d=fm(pack(r),invf(pack(p)));vector<L>A=basis({1,a}),B=basis({1,b});auto T=fq(A,B),Rc=fq(basis({1,a,c,fm(a,c)}),basis({1,b,c,fm(b,c)})),Rd=fq(basis({1,a,d,fm(a,d)}),basis({1,b,d,fm(b,d)}));assert(T.size()==(Q+1)*(Q+1));L hit=0;for(L t:Rc)if(Rd.count(t)){assert(T.count(t));hit++;}assert(hit==T.size());for(L t:T){auto W=basis({1,a,t,fm(t,b)});assert(W.size()==3);auto C=ext(W,c),D=ext(W,d);for(L x:C)assert(!D.count(x));}cout<<"PASS P="<<p<<" R="<<r<<" f="<<f<<" T="<<T.size()<<" intersection="<<hit<<"\n";}
int main(int argc,char**argv){assert(argc==4);setup();geom();ifstream in(argv[3]);U p,r,f;int n=0;while(in>>p>>r>>f){check(p,r,f,stoul(argv[1]),stoul(argv[2]));n++;}assert(n>0);cerr<<"PASS all "<<n<<" positive certificates\n";}
