#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;using M=uint16_t;using T=array<M,4>;
array<uint8_t,65536> rk{};
unsigned rank4(M x){unsigned p=0;for(unsigned c=0;c<4;c++){unsigned q=p;while(q<4&&!(x&(1u<<(4*q+c))))q++;if(q==4)continue;unsigned u=((x>>(4*p))^(x>>(4*q)))&15;x^=(u<<(4*p))^(u<<(4*q));for(unsigned j=p+1;j<4;j++)if(x&(1u<<(4*j+c)))x^=((x>>(4*p))&15)<<(4*j);++p;}return p;}
vector<array<int,5>> perms;
uint64_t sig(T a){uint64_t s=0;for(int i=1;i<16;i++){M z=0;for(int j=0;j<4;j++)if(i&(1<<j))z^=a[j];s=(s<<3)|rk[z];}return s;}
pair<uint64_t,vector<T>> canonical(T a){array<M,5>b={0,a[0],a[1],a[2],a[3]};uint64_t best=UINT64_MAX;vector<T> ts;for(auto p:perms){T t;for(int j=0;j<4;j++)t[j]=b[p[j+1]]^b[p[0]];uint64_t s=sig(t);if(s<best){best=s;ts.clear();}if(s==best)ts.push_back(t);}sort(ts.begin(),ts.end());ts.erase(unique(ts.begin(),ts.end()),ts.end());return {best,ts};}
M mul(M a,M b){M z=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)if((a&(1u<<(4*i+k)))&&(b&(1u<<(4*k+j))))z^=1u<<(4*i+j);return z;}
// Check P a_j = b_j R, both P and R invertible.
bool equiv(T a,T b){array<uint32_t,32> piv{};for(int k=0;k<4;k++)for(int i=0;i<4;i++)for(int j=0;j<4;j++){uint32_t x=0;for(int l=0;l<4;l++){if(a[k]&(1u<<(4*l+j)))x^=1u<<(4*i+l);if(b[k]&(1u<<(4*i+l)))x^=1u<<(16+4*l+j);}while(x){int h=31-__builtin_clz(x);if(piv[h])x^=piv[h];else {piv[h]=x;break;}}}
 auto verified=[&](uint32_t z){M p=M(z),r=M(z>>16);if(rk[p]!=4||rk[r]!=4)return false;for(int k=0;k<4;k++)assert(mul(p,a[k])==mul(b[k],r));return true;};
 vector<uint32_t> basis;for(int i=0;i<32;i++)if(!piv[i]){uint32_t x=1u<<i;for(int j=i+1;j<32;j++)if(piv[j]&&(__builtin_popcount(x&piv[j])&1))x^=1u<<j;basis.push_back(x);}
 // Non-equivalence need not be proved; if large nullity and quick search fails, retain extra rep.
 if(basis.size()>24){uint32_t z=0;for(auto v:basis)z^=v;if(verified(z))return true;return false;}
 uint32_t z=0;for(uint32_t i=1;i<(1u<<basis.size());i++){z^=basis[__builtin_ctz(i)];if(verified(z))return true;}return false;
}
int main(int argc,char**argv){for(int i=0;i<65536;i++)rk[i]=rank4(i);array<int,5> p={0,1,2,3,4};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));map<uint64_t,vector<T>> groups;long long seen=0,rep=0,checks=0;for(int f=1;f<argc;f++){ifstream in(argv[f]);assert(in);string s;int ti,r,a,b,c,d,mn;while(in>>s>>ti>>r>>a>>b>>c>>d>>mn){assert(s=="COVER");++seen;auto [key,ts]=canonical(T{M(a),M(b),M(c),M(d)});auto &g=groups[key];bool found=false;for(auto q:g){for(auto t:ts){++checks;if(equiv(t,q)){found=true;break;}}if(found)break;}if(!found){g.push_back(ts[0]);++rep;}}cerr<<argv[f]<<" seen="<<seen<<" groups="<<groups.size()<<" reps="<<rep<<" checks="<<checks<<"\n";}for(auto &[key,g]:groups)for(auto t:g)cout<<t[0]<<" "<<t[1]<<" "<<t[2]<<" "<<t[3]<<"\n";}
