// Exact trace-hyperplane sieve over F4, E=F16, L=E[rho]/(rho^9+rho^4+1).
#include <array>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using U=uint64_t;
constexpr U MASK=(1ULL<<36)-1;
int m4[4][4],m16[16][16],iv[16],sm[16][256];
int digit(U x,int i){return (x>>(4*i))&15;}
U scale(U x,int c){return U(sm[c][x&255])|(U(sm[c][(x>>8)&255])<<8)|(U(sm[c][(x>>16)&255])<<16)|(U(sm[c][(x>>24)&255])<<24)|(U(m16[c][x>>32])<<32);}
U rho(U x){U h=x>>32;return ((x<<4)&MASK)^h^(h<<16);}
int mul4(int a,int b){int x=0;if(b&1)x^=a;if(b&2)x^=((a<<1)&3)^((a&2)?3:0);return x;}
void init(){for(int a=0;a<4;a++)for(int b=0;b<4;b++)m4[a][b]=mul4(a,b);for(int a=0;a<16;a++)for(int b=0;b<16;b++){int A=a&3,B=a>>2,C=b&3,D=b>>2;int BD=m4[B][D];m16[a][b]=(m4[A][C]^m4[2][BD])|((m4[A][D]^m4[B][C]^BD)<<2);}for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(m16[a][b]==1)iv[a]=b;for(int a=1;a<16;a++)assert(iv[a]);for(int a=0;a<16;a++)for(int b=0;b<256;b++)sm[a][b]=m16[a][b&15]|(m16[a][b>>4]<<4);}
U mul(U a,U b){U z=0;for(int i=8;i>=0;i--)z=rho(z)^scale(a,digit(b,i));return z;}
// basis with coordinate tracking: eliminate vectors from lowest nonzero pivot.
struct Basis{U b[9]{},c[9]{};int n=0;bool add(U x){U y=1ULL<<(4*n);for(int i=0;i<9;i++)if(int a=digit(x,i)){if(b[i]){x^=scale(b[i],a);y^=scale(c[i],a);}else{b[i]=scale(x,iv[a]);c[i]=scale(y,iv[a]);n++;return true;}}return false;}U coords(U x)const{U y=0;for(int i=0;i<9;i++)if(int a=digit(x,i)){assert(b[i]);x^=scale(b[i],a);y^=scale(c[i],a);}assert(!x);return y;}};
struct Vec{int a[3];};
Vec cross(Vec a,Vec b){return {{m16[a.a[1]][b.a[2]]^m16[a.a[2]][b.a[1]],m16[a.a[2]][b.a[0]]^m16[a.a[0]][b.a[2]],m16[a.a[0]][b.a[1]]^m16[a.a[1]][b.a[0]]}};}
int dot(Vec a,Vec b){return m16[a.a[0]][b.a[0]]^m16[a.a[1]][b.a[1]]^m16[a.a[2]][b.a[2]];}
bool nonzero(Vec a){return a.a[0]|a.a[1]|a.a[2];}
int area(int a,int b){return m4[a&3][b>>2]^m4[a>>2][b&3];}
bool rank2(int a,int b,int c){return area(a,b)||area(a,c)||area(b,c);}
std::vector<Vec> lambdas;
std::vector<std::array<uint8_t,7>> slopes;
void init_projective(){for(int x=1;x<(1<<12);x++){int i=0;while(((x>>(4*i))&15)==0)i++;if(((x>>(4*i))&15)==1)lambdas.push_back({{x&15,(x>>4)&15,(x>>8)&15}});}assert(lambdas.size()==273);for(int x=1;x<(1<<14);x++){int i=0;while(((x>>(2*i))&3)==0)i++;if(((x>>(2*i))&3)==1){std::array<uint8_t,7>a;for(int j=0;j<7;j++)a[j]=(x>>(2*j))&3;slopes.push_back(a);}}assert(slopes.size()==5461);std::mt19937 rng(17053);std::shuffle(slopes.begin(),slopes.end(),rng);}
struct Stats{int pass=0,steps=0,singular=0,defect2=0,basefail=0,best=-1,bestLam=-1;};
Stats test(const std::array<U,3>&V,U r=16,bool full=false){Stats st;Basis B;for(auto v:V)if(!B.add(v)){st.basefail=1;return st;}for(auto v:V)if(!B.add(mul(r,v))){st.basefail=1;return st;}
 // choose an F-basis of K complementary to 1,r (embedded in E), using same E rank because E/F disjoint.
 Basis D;assert(D.add(1)&&D.add(r));std::array<U,7> ts;int tlen=0;for(int j=0;j<9;j++){U w=1ULL<<(4*j);if(D.add(w))ts[tlen++]=w;}assert(tlen==7);
 for(int j=0;j<9;j++)B.add(1ULL<<(4*j));assert(B.n==9);
 U C[7][3][4];for(int j=0;j<7;j++)for(int i=0;i<3;i++){U z=B.coords(mul(ts[j],V[i]));for(int a=0;a<4;a++)C[j][i][a]=scale(z,a);}
 std::vector<int> live(273),bad(273);for(int i=0;i<273;i++)live[i]=i;
 for(auto t:slopes){st.steps++;U a[3]={};for(int j=0;j<7;j++)if(t[j])for(int i=0;i<3;i++)a[i]^=C[j][i][t[j]];Vec rows[3];for(int j=0;j<3;j++)for(int i=0;i<3;i++)rows[j].a[i]=digit(a[i],6+j);
 Vec z=cross(rows[0],rows[1]);if(!nonzero(z)){z=cross(rows[0],rows[2]);if(!nonzero(z))z=cross(rows[1],rows[2]);}if(!nonzero(z)){st.defect2=1;return st;}if(dot(z,rows[0])||dot(z,rows[1])||dot(z,rows[2]))continue;
 st.singular++;
 U xy=0;for(int i=0;i<3;i++)xy^=scale(a[i],z.a[i]);assert((xy>>24)==0);Vec x{{digit(xy,0),digit(xy,1),digit(xy,2)}},y{{digit(xy,3),digit(xy,4),digit(xy,5)}};
 if(full){for(int i=0;i<273;i++){auto l=lambdas[i];if(!rank2(dot(l,x),dot(l,y),dot(l,z)))bad[i]++;}}
 else{int k=0;for(int i:live){auto l=lambdas[i];if(rank2(dot(l,x),dot(l,y),dot(l,z)))live[k++]=i;}live.resize(k);if(live.empty())return st;}
 }
 if(full){st.best=*std::min_element(bad.begin(),bad.end());st.bestLam=std::min_element(bad.begin(),bad.end())-bad.begin();st.pass=std::count(bad.begin(),bad.end(),0);}else{st.pass=live.size();if(st.pass)st.bestLam=live[0];}return st;
}
int main(int argc,char**argv){init();init_projective();int n=argc>1?atoi(argv[1]):1000;int mode=argc>2?atoi(argv[2]):0;uint64_t seed=argc>3?strtoull(argv[3],nullptr,10):17053;std::mt19937_64 rng(seed);long long steps=0,singular=0;int base=0,defect=0,success=0,best=999,maxsteps=0;auto start=std::chrono::steady_clock::now();for(int i=0;i<n;i++){std::array<U,3>V{1,rng()&MASK,rng()&MASK};U r=16;if(mode==1){V[1]&=(1ULL<<24)-1;V[2]&=(1ULL<<24)-1;}if(mode==2){V[1]&=(1ULL<<28)-1;V[2]&=(1ULL<<28)-1;}if(mode==3){for(int j=1;j<=2;j++)V[j]=(1ULL<<(4*(rng()%9)))^(U(4+(rng()%12))<<(4*(rng()%9)))^(U(4+(rng()%12))<<(4*(rng()%9)));}if(mode==4){r=0;for(int j=0;j<9;j++)r|=(rng()%4)<<(4*j);if(r==0||r<=3){i--;continue;}}bool full=(mode==5);Stats st=test(V,r,full);steps+=st.steps;singular+=st.singular;base+=st.basefail;defect+=st.defect2;maxsteps=std::max(maxsteps,st.steps);if(st.best>=0&&st.best<best){best=st.best;std::cout<<"new minimum bad "<<best<<" V "<<V[0]<<" "<<V[1]<<" "<<V[2]<<" lambda "<<st.bestLam<<" singular "<<st.singular<<"\n";}if(st.pass){success++;std::cout<<"SUCCESS V "<<V[0]<<" "<<V[1]<<" "<<V[2]<<" r "<<r<<" lambda index "<<st.bestLam<<" count "<<st.pass<<"\n";std::cout.flush();break;}if((i+1)%10000==0)std::cerr<<i+1<<" tests; maxsteps="<<maxsteps<<"\n";}std::cout<<"tested "<<n<<" mode "<<mode<<" basefail "<<base<<" defect2 "<<defect<<" pass "<<success<<" average slopes "<<double(steps)/n<<" average singular "<<double(singular)/n<<" maxsteps "<<maxsteps<<" time "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<" sec\n";return 0;}
