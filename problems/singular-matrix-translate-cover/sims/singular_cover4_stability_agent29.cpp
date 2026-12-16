#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;using M=uint16_t;using T=array<M,4>;
array<uint8_t,65536> rk{};
array<uint8_t,4096> normal{};
int parity(unsigned x){return __builtin_popcount(x)&1;}
unsigned rank4(M x){unsigned p=0;for(unsigned c=0;c<4;c++){unsigned q=p;while(q<4&&!(x&(1u<<(4*q+c))))q++;if(q==4)continue;unsigned u=((x>>(4*p))^(x>>(4*q)))&15;x^=(u<<(4*p))^(u<<(4*q));for(unsigned j=p+1;j<4;j++)if(x&(1u<<(4*j+c)))x^=((x>>(4*p))&15)<<(4*j);++p;}return p;}
unsigned eval(M a,unsigned v){unsigned z=0;for(int i=0;i<4;i++)z|=parity(((a>>(4*i))&15)&v)<<i;return z;}
M transpose(M a){M b=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(a&(1<<(4*i+j)))b|=1<<(4*j+i);return b;}
struct Rel{array<uint8_t,4> masks{};int n=0;};
// independent relation masks between the five nonzero covectors
Rel rels(array<unsigned,5> y){array<unsigned,4> v{},p{};Rel r;for(int i=0;i<5;i++){unsigned x=y[i],z=1<<i;while(x){int h=31-__builtin_clz(x);if(v[h]){x^=v[h];z^=p[h];}else{v[h]=x;p[h]=z;break;}}if(!x){assert(r.n<4);r.masks[r.n++]=z;}}return r;}
struct Constraint{array<M,4> forms{};uint8_t rhs=0,n=0;bool matches(M c)const{for(int j=0;j<n;j++)if(parity(forms[j]&c)!=((rhs>>j)&1))return false;return true;}};
struct Result{vector<M> values;int linrank=0,maxrank=0;size_t rect=0, nonlinear=0;};
Result stable(T B){array<M,16> piv{};vector<Constraint> constraints;Result R;for(unsigned u=1;u<16;u++){
 unsigned v=1u<<__builtin_ctz(u);array<unsigned,3> ker{};int k=0;for(int j=0;j<4;j++)if((1u<<j)!=v){unsigned z=(1u<<j);if(parity(z&u))z^=v;ker[k++]=z;}assert(k==3);
 array<unsigned,5> b{},bv{};for(int i=1;i<5;i++){for(int j=0;j<3;j++)b[i]|=eval(B[i-1],ker[j])<<(4*j);bv[i]=eval(B[i-1],v);}
 for(unsigned x=0;x<4096;x++)if(normal[x]){array<unsigned,5> y{};y[0]=normal[x];bool ok=true;for(int i=1;i<5;i++){y[i]=normal[x^b[i]];if(!y[i]){ok=false;break;}}if(!ok)continue;++R.rect;auto rel=rels(y);Constraint c;c.n=rel.n;for(int j=0;j<rel.n;j++){unsigned rr=rel.masks[j],rhs=parity(rr);for(int i=1;i<5;i++)if(rr&(1<<i)){c.forms[j]|=M(y[i])<<(4*(i-1));rhs^=parity(y[i]&bv[i]);}c.rhs|=rhs<<j;}assert(c.rhs!=0); // B itself is a cover
 if(c.n==1){M x=c.forms[0];assert(c.rhs==1);while(x){int h=31-__builtin_clz((unsigned)x);if(piv[h])x^=piv[h];else {piv[h]=x;++R.linrank;break;}}}else constraints.push_back(c);
 }
 }
 vector<M> basis;for(int i=0;i<16;i++)if(!piv[i]){M x=1u<<i;for(int j=i+1;j<16;j++)if(piv[j]&&parity(piv[j]&x))x^=1u<<j;basis.push_back(x);}assert(basis.size()+R.linrank==16);M c=0;for(unsigned i=0;i<(1u<<basis.size());i++){if(i)c^=basis[__builtin_ctz(i)];bool ok=true;for(auto &eq:constraints)if(eq.matches(c)){ok=false;break;}if(ok){R.values.push_back(c);R.maxrank=max(R.maxrank,int(rk[c]));}}
 R.nonlinear=constraints.size();return R;
}
int main(int argc,char**argv){for(int i=0;i<65536;i++)rk[i]=rank4(i);for(int x=0;x<4096;x++){unsigned count=0,y=0;for(unsigned z=1;z<16;z++)if(!parity(z&(x&15))&&!parity(z&((x>>4)&15))&&!parity(z&(x>>8))){++count;y=z;}if(count==1)normal[x]=y;}
 assert(argc>=2);ifstream in(argv[1]);assert(in);unsigned a,b,c,d;int i=0;size_t total=0,maxsize=0;array<size_t,5> rankcounts{};while(in>>a>>b>>c>>d){T B={M(a),M(b),M(c),M(d)};auto R=stable(B);auto Tr=B;for(auto &v:Tr)v=transpose(v);auto S=stable(Tr);total+=R.values.size();maxsize=max(maxsize,R.values.size());++rankcounts[R.maxrank];cout<<i<<" "<<R.values.size()<<" "<<S.values.size()<<" "<<R.maxrank<<" "<<S.maxrank<<" "<<R.linrank<<" "<<S.linrank<<" "<<R.rect<<" "<<S.rect<<"\n";if(argc>2){ofstream f(string(argv[2])+to_string(i)+".txt");assert(f);for(M c:R.values)f<<c<<" ";f<<"\n";for(M c:S.values)f<<c<<" ";f<<"\n";}++i;}cerr<<"reps="<<i<<" stable total="<<total<<" maxsize="<<maxsize<<" rankcounts=";for(auto c:rankcounts)cerr<<c<<",";cerr<<"\n";
}
