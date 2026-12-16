// Exact modulo-two and lift constraints from saturated integer moment polynomials.
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <algorithm>
#include <string>
#include <omp.h>
using namespace std;using U=uint32_t;using V=uint64_t;
struct Basis{array<V,32>a{};bool add(V x){for(int i=31;i>=0;i--)if(x>>i&1){if(a[i])x^=a[i];else{a[i]=x;return true;}}return x==0;}};
struct Cand{U r;Basis b;};
struct Term{U support,odd,one;unsigned char c;array<unsigned char,4>ex;};
struct Form{string name;vector<Term>terms;bool even_cross=true;};
template<class T> void read(ifstream&f,T&v){f.read((char*)&v,sizeof(T));assert(f);}
Form load(ifstream&f){U n,m;read(f,n);read(f,m);Form a;a.name.resize(n);f.read(a.name.data(),n);a.terms.resize(m);for(auto&t:a.terms){read(f,t.support);read(f,t.odd);read(f,t.c);read(f,t.ex);assert(t.c>0&&t.c<8);t.one=0;for(int j=0;j<4&&t.ex[j];){int k=j+1;while(k<4&&t.ex[k]==t.ex[j])k++;if(k-j==1)t.one|=U(1)<<(t.ex[j]-1);j=k;}if((t.c&1)&&__builtin_popcount(t.odd)>1)a.even_cross=false;}return a;}
bool check(Cand&x,const Form&f){unsigned v=0;U g=0;for(auto&t:f.terms){U missing=t.support&~x.r;if(!missing){v+=t.c;g^=t.odd*(t.c&1);}else if(!(missing&(missing-1)))g^=(t.one&missing)*(t.c&1);}if(v&1)return false;if(!x.b.add(V(g)|(V((v>>1)&1)<<32)))return false;
 if(g||!f.even_cross)return true;
 if(v&3)return false;array<unsigned,32>gg{};U diag=0;for(auto&t:f.terms){U missing=t.support&~x.r;if(missing&&(missing&(missing-1)))continue;for(int i=0;i<4&&t.ex[i];){int j=i+1;while(j<4&&t.ex[j]==t.ex[i])j++;int a=t.ex[i]-1,e=j-i;U bit=U(1)<<a;if(!missing||(missing==bit&&e==1))gg[a]+=t.c*e;if((!missing||(missing==bit&&e==2))&&((t.c*(e*(e-1)/2))&1))diag^=bit;i=j;}}
 U row=diag;for(int j=0;j<32;j++){assert(!(gg[j]&1));if(gg[j]&2)row^=U(1)<<j;}return x.b.add(V(row)|(V((v>>2)&1)<<32));}
int main(){ifstream f("parity_gate_lifts67.bin",ios::binary);assert(f);U n,m;read(f,n);read(f,m);vector<Cand>C(n);for(auto&c:C){read(f,c.r);for(U j=0;j<m;j++){V v;read(f,v);assert(c.b.add(v));}}ifstream g("moment_gate_data67.bin",ios::binary);assert(g);read(g,n);for(U i=0;i<n;i++){auto a=load(g);double st=omp_get_wtime();vector<unsigned char>keep(C.size());
 #pragma omp parallel for schedule(static)
 for(size_t j=0;j<C.size();j++)keep[j]=check(C[j],a);
 size_t k=0;for(size_t j=0;j<C.size();j++)if(keep[j])C[k++]=C[j];C.resize(k);cerr<<a.name<<" terms "<<a.terms.size()<<" even-cross "<<a.even_cross<<" pass "<<k<<" sec "<<omp_get_wtime()-st<<'\n';}
 ofstream out("parity_moment_gate67.bin",ios::binary);for(auto&c:C)out.write((char*)&c.r,4);ofstream lifts("parity_moment_lifts67.bin",ios::binary);U z=C.size(),r=32;lifts.write((char*)&z,4);lifts.write((char*)&r,4);for(auto&c:C){lifts.write((char*)&c.r,4);lifts.write((char*)c.b.a.data(),32*8);}assert(out&&lifts);cerr<<"PASS "<<C.size()<<"\n";}
