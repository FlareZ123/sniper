/* Exact even-degree (m=10) candidate sieve: all q+1 primitive reps must be rational-good,
   except the scalar quadratic-subfield class. Run after rational_fourth.cpp census.
   g++ -O3 -march=native -fopenmp -std=c++17 -DPRIME=7 even_pencils_agent25.cpp -o ev7
   OMP_NUM_THREADS=4 ./ev7 good7.txt (analogous PRIME=5). */
#define main rational_fourth_unused_main
#include "rational_fourth.cpp"
#undef main
#include <omp.h>
constexpr int M=10;constexpr L MON=1ull<<(4*M),MASK=MON-1;
U code10(L a){assert(deg(a)<10);return codeTab[a&65535]+qp(4)*codeTab[(a>>16)&65535]+qp(8)*codeTab[a>>32];}
L mulmod(L a,L b,L f){L z=0;for(int i=9;i>=0;i--){z<<=4;if(z&MON)z=sub(z,sc(f,lc(z)));if(b>>(4*i)&15)z=add(z,sc(a,b>>(4*i)&15));}return z;}
L powmod(L a,L n,L f){L z=1;while(n){if(n&1)z=mulmod(z,a,f);a=mulmod(a,a,f);n>>=1;}return z;}
bool irr10(L f){for(int a=0;a<Q;a++){int z=0;for(int i=10;i>=0;i--)z=(z*a+(f>>(4*i)&15))%Q;if(!z)return false;}if(powmod(16,qp(10),f)!=16)return false;return gcdp(sub(powmod(16,qp(5),f),16),f)==1&&gcdp(sub(powmod(16,qp(2),f),16),f)==1;}
vector<pair<L,L>> families;
int main(int argc,char**argv){assert(argc==2);setup();ifstream in(argv[1]);U a,b;while(in>>a>>b){L p=pack(a),r=pack(b);assert(gcdp(p,r)==1&&deg(p)<5&&deg(r)==5);families.emplace_back(p,r);}assert(!families.empty());atomic<L> clusters(0),clusterirr(0),subfields(0),subirr(0),pairs(0);double st=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<(int)families.size();i++){auto [p,r]=families[i];vector<U> v;v.reserve((families.size()-1)*Q*Q*(Q-1));for(int j=0;j<(int)families.size();j++)if(i!=j){auto [s,t]=families[j];L a=mul(p,s),b=mul(p,t),c=mul(r,s),d=mul(r,t);assert(deg(d)==10&&lc(d)==1);d&=MASK;L av[Q],bv[Q],cv[Q];for(int h=0;h<Q;h++){av[h]=sc(a,h);bv[h]=sc(b,h);cv[h]=sc(c,h);}for(int y=0;y<Q;y++)for(int z=0;z<Q;z++){L e=add(d,add(bv[y],cv[z]));for(int x=0;x<Q;x++)if(x!=y*z%Q)v.push_back(code10(add(e,av[x])));}}
 assert(v.size()==(families.size()-1)*Q*Q*(Q-1));pairs+=v.size();sort(v.begin(),v.end());for(size_t a=0,b=0;a<v.size();a=b){b=a+1;while(b<v.size()&&v[a]==v[b])b++;if(b-a<Q)continue;clusters++;L f=pack(v[a])|MON;bool ir=irr10(f);if(ir)clusterirr++;
 #pragma omp critical
 cout<<"CLUSTER q="<<Q<<" P="<<code(p)<<" R="<<code(r)<<" f="<<v[a]<<" neighbors="<<b-a<<" irreducible="<<ir<<"\n";}
 L pp=mul(p,p),pr=mul(p,r),rr=mul(r,r);for(int tr=0;tr<Q;tr++)for(int no=0;no<Q;no++){bool good=true;for(int x=0;x<Q;x++)if((x*x+Q-tr*x%Q+no)%Q==0){good=false;break;}if(!good)continue;subfields++;L f=add(rr,sub(sc(pp,no),sc(pr,tr)));assert(deg(f)==10&&lc(f)==1);if(irr10(f)){subirr++;
 #pragma omp critical
 cout<<"SUBFIELD q="<<Q<<" P="<<code(p)<<" R="<<code(r)<<" f="<<code10(f&MASK)<<"\n";}}
 }
 cerr<<"TOTAL q="<<Q<<" pencils="<<families.size()<<" oriented_pair_relations="<<pairs<<" clusters="<<clusters<<" cluster_irr="<<clusterirr<<" subfield_polynomials="<<subfields<<" subfield_irr="<<subirr<<" seconds="<<omp_get_wtime()-st<<"\n";
}
