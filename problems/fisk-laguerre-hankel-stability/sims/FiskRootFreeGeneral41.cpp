// Fixed-degree scalar-CF and determinant Taylor certificate, m=10 or 11.
// Analytic endpoint sectors are stated in bulk-1011-agent41.md.
#define main rootfree_point_main
#include "FiskRootFree41.cpp"
#undef main
static int M=10,K=5,P=6,A0=90,D0=45;
Z scalarW(int N,double Y,const I&h,bool&ok){
 int L=2*N;double lg=0;for(int j=0;j<L;j++){lg+=log2(2*Y)-2*log2(double(M+j));if(lg+log2(2*Y/(M+1.+j))<-prec-16){L=j+1;break;}}
 I YI=I::dy(Y),rad(0);Z t=zr();for(int j=L-1;j>=0;j--){I a=(j%2?N+M+j/2:N-j/2)*h*YI;
  I d=I(M+j)+t.r,mm=sq(d)+sq(t.i),mod=rt(mm),gap=mod-rad;if(!gap.pos()){ok=false;return zr();}
  Z v{a*t.i/mm,a*d/mm},c{v.r.mid(),v.i.mid()};rad=upperpoint(a*rad/(mod*gap)+ab(v.r-c.r)+ab(v.i-c.i));t=std::move(c);
 }
 if(L<2*N){I b=2*YI/unsigned(M+L);for(int j=0;j<L;j++)b=b*(2*YI)/static_cast<unsigned long>((M+j)*(M+j));rad=upperpoint(rad+b);}
 I err=sym(rad);return {t.r+err,t.i+err};
}
vector<Z> sumPowers(int N,double Y,const I&h,bool&ok){int n=M+P;vector<Z>G(n),C(n);G[0]=scalarW(N,Y,h,ok);if(!ok)return G;Z B{I(0),I::dy(Y)*h};
 for(int j=0;j<n-1;j++){Z c=zr();for(int l=0;l<=j/2;l++)c=c+((2*l==j)?1:2)*(G[l]*G[j-l]);C[j]=std::move(c);Z a=(j==0?N*B:zr())-(zr(M+j)+B)*G[j]-C[j];if(j)a=a-B*G[j-1]-C[j-1];G[j+1]=a/unsigned(j+1);}return G;
}
long pfcoef(int p,int a,int j){long x=0;for(int l=0;l<=a;l++){int s=p-j-l;if(s>=0)x+=((a-l)%2?-1:1)*choose(a,l)*choose(p+s-1,s)*(1L<<(p-1-s));}return x;}
Poly detDynamic(const vector<Poly>&H,const I&atom){int n=H[0].size(),lim=1<<K;vector<Poly>D(lim);D[0]=Poly(n);D[0][0]=zr(1);
 for(int mask=1;mask<lim;mask++){int r=__builtin_popcount(unsigned(mask))-1;D[mask]=Poly(n);for(int j=0;j<K;j++)if(mask&(1<<j)){Poly a=H[r+j];if(r==K-1&&j==K-1)a[0].r=a[0].r+atom;D[mask]=padd(D[mask],pmul(D[mask^(1<<j)],a),__builtin_popcount(unsigned(mask>>(j+1)))%2);}}return std::move(D[lim-1]);}
I detReal(const vector<I>&H,const I&atom){int lim=1<<K;vector<I>D(lim);D[0]=I(1);for(int mask=1;mask<lim;mask++){int r=__builtin_popcount(unsigned(mask))-1;for(int j=0;j<K;j++)if(mask&(1<<j)){I a=H[r+j];if(r==K-1&&j==K-1)a=a+atom;I term=D[mask^(1<<j)]*a;D[mask]=__builtin_popcount(unsigned(mask>>(j+1)))%2?D[mask]-term:D[mask]+term;}}return D[lim-1];}
I gram(const vector<Z>&G,const I&atom,double Y){vector<I>B[2];for(int p=K;p<=K+M%2;p++)for(int a=1;a<2*K;a++){Z z=zr();for(int j=1;j<=p;j++)z=z+((j%2?1:-1)*pfcoef(p,a,j))*G[j-1];B[p-K].push_back(rot(z,a).r/unsigned(1UL<<(2*p-2)));}
 if(!(M%2))return detReal(B[0],atom);
 // Choose dyadic lambda=1/scale by heuristic and check several nearby values.
 int e0=max(0,min(10,int(floor(log2(double(M*M)/4/Y)))));I best;bool found=false;for(int e=max(0,e0-2);e<=min(10,e0+2);e++){unsigned long scale=1UL<<e;vector<I>H;for(int a=0;a<2*K-1;a++)H.push_back((B[0][a]/scale+long(scale)*B[1][a])/2);I d=detReal(H,I(0));if(d.ok()&&mpfr_cmp_si(d.h,0)>0&&(!found||mpfr_cmp(d.h,best.h)<0)){best=d;found=true;}}return best;
}
Z multiplier(int N,double lo,double hi){I Y;mpfr_set_d(Y.l,lo,DN);mpfr_set_d(Y.h,hi,UP);I z=Y/static_cast<unsigned long>((2L*N+M)*(2L*N+M)),a=I(A0)/(I(A0)+Y),b=I(1)/(I(1)+z);Z m1{a,I(1)-a},m2{b,I(1)-b};Z q=powZ(m1,D0/2)*powZ(m2,D0/2);if(D0%2){auto csqrt=[](const Z&w){I r=rt((mag(w)+w.r)/2);return Z{r,w.i/(2*r)};};q=q*csqrt(m1)*csqrt(m2);}
 if(!(M%2)){I zz=rt(I(1)+sq(z))+z,dp=rt(z/(2*zz)),dq=rt(z*zz/2);q=q*powZ(Z{I(1)/2+dp,-(z+dq)},K);}return q;
}
int certify(int N,double lo,double hi,double&margin){double Y=(lo+hi)*.5;I h=I(2)/unsigned(2*N+M),atom=M%2?I(0):I::dy(Y)*h;bool ok=true;auto G=sumPowers(N,Y,h,ok);if(!ok)return -1;vector<Poly>H(2*K-1,Poly(P+1));for(int a=1;a<2*K;a++)for(int d=0;d<=P;d++){Z s=zr();for(int l=0;l<=a;l++)s=s+choose(a,l)*G[M+d-a+l-1];H[a-1][d]=((M-1-a)%2?-1:1)*choose(M-1+d,d)*rot(s,a-M);}
 I A=gram(G,atom,Y);if(!A.ok()||mpfr_cmp_si(A.h,0)<=0)return -1;A=upperpoint(A);Poly D=detDynamic(H,atom);I delta;mpfr_set_d(delta.l,lo,DN);mpfr_set_d(delta.h,hi,UP);delta=delta/I::dy(Y)-I(1);I r=upperpoint(ab(delta));int power=M*K;I den=I(1)-r*(power+P+1)/unsigned(P+2);if(!den.pos())return -1;I err=A*choose(power+P,P+1)*powI(r,P+1)/den;
 Z s=D[P];for(int j=P-1;j>=0;j--)s=D[j]+delta*s;I pad=sym(upperpoint(err));s.r=s.r+pad;s.i=s.i+pad;s=s*multiplier(N,lo,hi);if(!s.r.ok()||!s.i.ok())return -1;array<I,4>v{s.r,s.i,-s.r,-s.i};int best=0;for(int j=1;j<4;j++)if(mpfr_cmp(v[j].l,v[best].l)>0)best=j;if(!v[best].pos())return -1;margin=v[best].lower();return best;
}
int main(int argc,char**argv){if(argc<4){fprintf(stderr,"usage: pointgeneral m A B [bits=512] [P=6]\n");return 2;}M=atoi(argv[1]);K=M/2;D0=K*(2*K+2*(M%2)-1);A0=2*D0;int A=atoi(argv[2]),B=atoi(argv[3]);prec=argc>4?atoi(argv[4]):512;P=argc>5?atoi(argv[5]):6;assert((M==10||M==11)&&A>=K+3+(M%2)&&B>=A&&B<=10000&&prec>=128&&P>=2&&P<=8);auto start=chrono::steady_clock::now();uint64_t total=0;
 for(int N=A;N<=B;N++){double lo=1,hi=M==10?(N>=395?19600:24.*(2*N+M)*(2*N+M)):(N>=495?32400:28.*(2*N+M)*(2*N+M));struct Box{double a,b;int d;};vector<Box>todo{{lo,hi,0}};double end=lo,worst=numeric_limits<double>::infinity();int axis=0,turn=0,depth=0;uint64_t leaves=0,splits=0,evals=0;
  while(!todo.empty()){auto b=todo.back();todo.pop_back();double mid=(b.a+b.b)*.5,margin=0;int a=-1;if((b.b-b.a)/(b.b+b.a)<double(P+2)/(M*K+P+1)){a=certify(N,b.a,b.b,margin);evals++;}if(a>=0){assert(b.a==end);int d=(a-axis+4)%4;if(d==2)return 3;turn+=d==3?-1:d;axis=a;end=b.b;leaves++;worst=min(worst,margin);depth=max(depth,b.d);}else{if(b.d>=50||mid<=b.a||mid>=b.b){fprintf(stderr,"FAIL m%d N%d Y %.17g..%.17g bits%d\n",M,N,b.a,b.b,prec);return 4;}splits++;todo.push_back({mid,b.b,b.d+1});todo.push_back({b.a,mid,b.d+1});}}
  assert(end==hi&&leaves==splits+1);int last=(4-axis)%4;if(last==2)return 5;turn+=last==3?-1:last;assert(turn%4==0);if(turn){fprintf(stderr,"NONZERO m%d N%d winding=%d\n",M,N,turn/4);return 6;}total+=leaves;printf("PASS m=%d N=%d Y=[1,%.0f] bits=%d P=%d leaves=%llu splits=%llu evals=%llu depth=%d margin=%.6g zero winding time=%.2f\n",M,N,hi,prec,P,(unsigned long long)leaves,(unsigned long long)splits,(unsigned long long)evals,depth,worst,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);
 }printf("ALL PASS m=%d N=%d..%d leaves=%llu time=%.2f\n",M,A,B,(unsigned long long)total,chrono::duration<double>(chrono::steady_clock::now()-start).count());return 0;
}
