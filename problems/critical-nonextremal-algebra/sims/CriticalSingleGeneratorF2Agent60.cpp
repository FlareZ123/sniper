/* Exact enumeration for 3D -> 4D critical equal-variety pairs over F_2.
   See analytic reduction in companion manuscript. No random choices. */
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using U64=uint64_t;using U32=uint32_t;using Vec=vector<int>;using Bits=vector<U64>;
struct Alg {
 int n,s;array<int,16> t{};array<array<int,16>,16> m{};
 Alg(int n_=0):n(n_),s(1<<n_){}
 int& at(int i,int j){return t[i*n+j];} int at(int i,int j)const{return t[i*n+j];}
 void init(){for(int x=0;x<s;x++)for(int y=0;y<s;y++){int z=0;for(int i=0;i<n;i++)if(x>>i&1)for(int j=0;j<n;j++)if(y>>j&1)z^=at(i,j);m[x][y]=z;}}
 U64 key()const{U64 z=0;for(int i=0;i<n*n;i++)z|=U64(t[i])<<(n*i);return z;}
};
Alg decode(int n,U64 k){Alg a(n);for(int i=0;i<n*n;i++)a.t[i]=(k>>(n*i))&((1<<n)-1);a.init();return a;}
int lin_apply(const Vec& cols,int x){int y=0;for(int i=0;i<(int)cols.size();i++)if(x>>i&1)y^=cols[i];return y;}
Vec inverse(const Vec&cols){Vec inv(1<<cols.size(),-1);for(int x=0;x<(int)inv.size();x++){int y=lin_apply(cols,x);if(inv[y]!=-1)return{};inv[y]=x;}return inv;}
vector<pair<Vec,Vec>> gl[5];
void gen_gl(int n,Vec c={}){if((int)c.size()==n){auto inv=inverse(c);if(!inv.empty())gl[n].push_back({c,inv});return;}for(int x=1;x<(1<<n);x++){auto v=c;v.push_back(x);bool ok=1;for(int y=0;y<(1<<(int)c.size());y++)if(lin_apply(c,y)==x)ok=0;if(ok)gen_gl(n,v);}}
U64 transform(const Alg&a,const Vec&c,const Vec&inv){U64 k=0;for(int i=0;i<a.n;i++)for(int j=0;j<a.n;j++)k|=U64(inv[a.m[c[i]][c[j]]])<<(a.n*(i*a.n+j));return k;}
U64 canon(const Alg&a){U64 k=a.key();for(auto&[c,inv]:gl[a.n])k=min(k,transform(a,c,inv));return k;}
vector<U32> spaces[5];
U32 extend(U32 s,int x,int n){U32 t=s;for(int y=0;y<(1<<n);y++)if(s>>y&1)t|=1u<<(x^y);return t;}
void gen_spaces(int n){set<U32> s{1};vector<U32> v{1};for(int i=0;i<(int)v.size();i++)for(int x=1;x<(1<<n);x++)if(!(v[i]>>x&1)){U32 t=extend(v[i],x,n);if(s.insert(t).second)v.push_back(t);}spaces[n]=v;}
bool sub(const Alg&a,U32 U){for(int x=0;x<a.s;x++)if(U>>x&1)for(int y=0;y<a.s;y++)if((U>>y&1)&&!(U>>a.m[x][y]&1))return 0;return 1;}
bool ideal(const Alg&a,U32 U){for(int x=0;x<a.s;x++)if(U>>x&1)for(int j=0;j<a.n;j++){int y=1<<j;if(!(U>>a.m[x][y]&1)||!(U>>a.m[y][x]&1))return 0;}return 1;}
bool mono(const Alg&a){int z=1<<(a.n-1);for(U32 U:spaces[a.n])if(U!=1&&!(U>>z&1)&&ideal(a,U))return 0;return 1;}
U32 gen_close(const Alg&a,Vec g){U32 U=1;for(int x:g)U=extend(U,x,a.n);while(1){U32 V=U;for(int x=0;x<a.s;x++)if(U>>x&1)for(int y=0;y<a.s;y++)if(U>>y&1)V=extend(V,a.m[x][y],a.n);if(U==V)return U;U=V;}}
Vec min_gens(const Alg&a){U32 all=(1u<<a.s)-1;for(int k=1;k<=a.n;k++){for(U32 mask=1;mask<(1u<<(a.s-1));mask++)if(__builtin_popcount(mask)==k){Vec g;for(int x=1;x<a.s;x++)if(mask>>(x-1)&1)g.push_back(x);if(gen_close(a,g)==all)return g;}}abort();}
vector<Alg> quotient2(){set<U64>S;for(U64 k=0;k<256;k++)S.insert(canon(decode(2,k)));vector<Alg>v;for(U64 k:S)v.push_back(decode(2,k));return v;}
vector<Alg> quotient3(const vector<Alg>&q2){set<U64>S;
 // Direct products B (2D) x C (1D).
 for(auto&b:q2)for(int c=0;c<2;c++){Alg a(3);for(int i=0;i<2;i++)for(int j=0;j<2;j++)a.at(i,j)=b.at(i,j);a.at(2,2)=4*c;a.init();S.insert(canon(a));}
 // Fiber products of two 2D quotients over a common 1D quotient.
 // e^2=a e+b u+c v, e u=d u,u e=f u,u^2=g u,e v=h v,v e=i v,v^2=j v.
 for(int k=0;k<512;k++){Alg a(3);a.at(0,0)=k&7;a.at(0,1)=2*(k>>3&1);a.at(1,0)=2*(k>>4&1);a.at(1,1)=2*(k>>5&1);a.at(0,2)=4*(k>>6&1);a.at(2,0)=4*(k>>7&1);a.at(2,2)=4*(k>>8&1);a.init();S.insert(canon(a));}
 // Monolithic in V2: symmetric nondegenerate bilinear form on 2D, central annihilator.
 for(int a=0;a<2;a++)for(int b=0;b<2;b++)for(int c=0;c<2;c++)if((a*c)^b){Alg h(3);h.at(0,0)=4*a;h.at(0,1)=h.at(1,0)=4*b;h.at(1,1)=4*c;h.init();S.insert(canon(h));}
 vector<Alg>v;for(U64 k:S)v.push_back(decode(3,k));return v;
}
Alg extension(const Alg&q,int l,int r,int C){Alg a(q.n+1);int z=q.s;for(int i=0;i<q.n;i++)for(int j=0;j<q.n;j++)a.at(i,j)=q.at(i,j)^((C>>(i*q.n+j)&1)*z);for(int i=0;i<q.n;i++){a.at(i,q.n)=(l>>i&1)*z;a.at(q.n,i)=(r>>i&1)*z;}a.init();return a;}
int ext_key(const Alg&a,const Vec&cols,const Vec&inv){int n=a.n-1,z=1<<n,L=0,R=0,C=0;for(int i=0;i<n;i++){L|=(inv[a.m[cols[i]][z]]>>n&1)<<i;R|=(inv[a.m[z][cols[i]]]>>n&1)<<i;for(int j=0;j<n;j++)C|=(inv[a.m[cols[i]][cols[j]]]>>n&1)<<(i*n+j);}return L|(R<<n)|(C<<(2*n));}
vector<Alg> extensions(const vector<Alg>&qs){vector<Alg>out;long long all=0,orbits=0;for(auto&q:qs){int n=q.n;vector<pair<Vec,Vec>>maps;for(auto&[c,inv]:gl[n])if(transform(q,c,inv)==q.key()){for(int ph=0;ph<q.s;ph++){Vec col=c;for(int i=0;i<n;i++)col[i]|=(ph>>i&1)*q.s;col.push_back(q.s);maps.push_back({col,inverse(col)});}}
 vector<uint8_t>seen(1<<(2*n+n*n));for(int L=0;L<q.s;L++)for(int R=0;R<q.s;R++)if(!L||!R||L==R)for(int C=0;C<(1<<(n*n));C++){all++;int k=L|(R<<n)|(C<<(2*n));if(seen[k])continue;Alg a=extension(q,L,R,C);orbits++;for(auto&[c,inv]:maps)seen[ext_key(a,c,inv)]=1;if(mono(a))out.push_back(a);}}
 cerr<<"extensions dimension "<<(qs.empty()?0:qs[0].n+1)<<": all="<<all<<" orbits="<<orbits<<" monolithic="<<out.size()<<"\n";return out;
}
// Canonical exact relation pattern of the one-generator free algebra.
vector<U64> unary(const Alg&a){vector<U64> vals,signature;array<U64,64> row{},co{};auto add=[&](U64 v){U64 original=v,c=0;while(v){int p=63-__builtin_clzll(v);if(row[p]){v^=row[p];c^=co[p];}else{assert(vals.size()<64);U64 b=1ull<<vals.size();row[p]=v;co[p]=c^b;vals.push_back(original);return b;}}return c;};U64 x=0;for(int v=0;v<a.s;v++)x|=U64(v)<<(a.n*v);signature.push_back(add(x));auto mul=[&](U64 x,U64 y){U64 r=0;for(int v=0;v<a.s;v++)r|=U64(a.m[(x>>(a.n*v))&(a.s-1)][(y>>(a.n*v))&(a.s-1)])<<(a.n*v);return r;};for(int i=0;i<(int)vals.size();i++)for(int j=0;j<=i;j++){signature.push_back(add(mul(vals[i],vals[j])));if(i!=j)signature.push_back(add(mul(vals[j],vals[i])));}signature.push_back(vals.size());return signature;}
struct VecHash{size_t operator()(const vector<U64>&v)const{U64 h=0x9e3779b97f4a7c15ull;for(U64 x:v)h^=x+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2);return h;}};
// Exact binary term relation pattern up to fixed total degree.
// Equal identities imply identical dependence coefficients in the canonical ordered basis.
struct Word{int l,r,deg;};vector<Word> words;
void gen_words(int deg){words={{-1,0,1},{-1,1,1}};for(int d=2;d<=deg;d++){int n=words.size();for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(words[i].deg+words[j].deg==d)words.push_back({i,j,d});}}
void bxor(Bits&x,const Bits&y){for(int i=0;i<(int)x.size();i++)x[i]^=y[i];}
int high(const Bits&x){for(int i=(int)x.size()-1;i>=0;i--)if(x[i])return 64*i+63-__builtin_clzll(x[i]);return -1;}
void bitset_bit(Bits&b,int p){b[p>>6]|=1ull<<(p&63);}
int bitget(const Bits&b,int p){return b[p>>6]>>(p&63)&1;}
Bits eval_mul(const Alg&a,const Bits&x,const Bits&y,int W){Bits r(a.n*W);for(int i=0;i<a.n;i++)for(int j=0;j<a.n;j++){int c=a.at(i,j);if(!c)continue;for(int h=0;h<a.n;h++)if(c>>h&1)for(int w=0;w<W;w++)r[h*W+w]^=x[i*W+w]&y[j*W+w];}return r;}
vector<U64> binsig(const Alg&a){int W=(a.s*a.s+63)/64,L=a.n*W,CW=(words.size()+63)/64;vector<Bits>vals;vector<Bits>red,co;vector<int>piv(64*L,-1);vector<U64>sig;for(auto&w:words){Bits x(L);if(w.l<0){for(int i=0;i<a.s*a.s;i++){int v=w.r?i/a.s:i%a.s;for(int b=0;b<a.n;b++)if(v>>b&1)bitset_bit(x,b*64*W+i);}}else x=eval_mul(a,vals[w.l],vals[w.r],W);vals.push_back(x);Bits c(CW);while(1){int p=high(x);if(p<0)break;if(piv[p]<0){int k=red.size();piv[p]=k;bitset_bit(c,k);red.push_back(move(x));co.push_back(c);c.assign(CW,0);bitset_bit(c,k);break;}int k=piv[p];bxor(x,red[k]);bxor(c,co[k]);}for(U64 z:c)sig.push_back(z);}sig.push_back(red.size());return sig;}
struct Block{const Alg* a;vector<Vec> ass;int W,off;};
vector<Vec> assignments(int s,int n){int N=1;for(int i=0;i<n;i++)N*=s;vector<Vec>v(N,Vec(n));for(int k=0;k<N;k++){int x=k;for(int j=0;j<n;j++){v[k][j]=x%s;x/=s;}}return v;}
struct R{Bits v;int tar;};
// Exact free-algebra membership test with a finite generating tuple of target.
// Return -1 only if configured cap exceeded; exhaustive conclusion demands zero unknowns.
int member(vector<Block>blocks,const Alg&target,const Vec&g,int cap=2500){int L=0;for(auto&b:blocks){b.W=(b.ass.size()+63)/64;b.off=L;L+=b.a->n*b.W;}vector<R>basis;vector<int>piv(64*L,-1);auto add=[&](Bits v,int t){while(1){int p=high(v);if(p<0)return !t;if(piv[p]<0){piv[p]=basis.size();basis.push_back({move(v),t});return true;}auto&r=basis[piv[p]];bxor(v,r.v);t^=r.tar;}};for(int j=0;j<(int)g.size();j++){Bits v(L);for(auto&b:blocks)for(int k=0;k<(int)b.ass.size();k++)for(int h=0;h<b.a->n;h++)if(b.ass[k][j]>>h&1)bitset_bit(v,64*(b.off+h*b.W)+k);if(!add(move(v),g[j]))return 0;}for(int i=0;i<(int)basis.size();i++){if((int)basis.size()>cap)return -1;for(int j=0;j<=i;j++)for(int side=0;side<1+(i!=j);side++){int u=side?j:i,v=side?i:j;Bits out(L);auto&x=basis[u].v;auto&y=basis[v].v;for(auto&b:blocks)for(int a=0;a<b.a->n;a++)for(int c=0;c<b.a->n;c++){int z=b.a->at(a,c);if(!z)continue;for(int h=0;h<b.a->n;h++)if(z>>h&1)for(int w=0;w<b.W;w++)out[b.off+h*b.W+w]^=x[b.off+a*b.W+w]&y[b.off+c*b.W+w];}int t=target.m[basis[u].tar][basis[v].tar];if(!add(move(out),t))return 0;}}return 1;}
int mem_one(const Alg&source,const Alg&target,const Vec&g){return member({{&source,assignments(source.s,g.size()),0,0}},target,g);}
int mem_proper(const Alg&A,const Alg&D,const Vec&g){set<Vec> as;for(U32 U:spaces[4])if(__builtin_popcount(U)<A.s&&sub(A,U)){Vec el;for(int x=0;x<A.s;x++)if(U>>x&1)el.push_back(x);for(auto&idx:assignments(el.size(),g.size())){Vec v;for(int i:idx)v.push_back(el[i]);as.insert(v);}}Alg Q(3);for(int i=0;i<3;i++)for(int j=0;j<3;j++)Q.at(i,j)=A.at(i,j)&7;Q.init();return member({{&A,vector<Vec>(as.begin(),as.end()),0,0},{&Q,assignments(8,g.size()),0,0}},D,g);}
bool embeds(const Alg&D,const Alg&A){for(int x=1;x<A.s;x++)for(int y=1;y<A.s;y++)if(y!=x)for(int z=1;z<A.s;z++)if(z!=x&&z!=y&&z!=(x^y)){Vec c={x,y,z};bool ok=1;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(lin_apply(c,D.at(i,j))!=A.m[c[i]][c[j]])ok=0;if(ok)return 1;}return 0;}
bool section(const Alg&D,const Alg&A){Alg Q(3);for(int i=0;i<3;i++)for(int j=0;j<3;j++)Q.at(i,j)=A.at(i,j)&7;Q.init();return canon(Q)==canon(D)||embeds(D,A);}
void print_alg(const Alg&a){for(int i=0;i<a.n;i++){for(int j=0;j<a.n;j++)cout<<a.at(i,j)<<",";cout<<";";}}
int main(int argc,char**argv){for(int n=2;n<=3;n++)gen_gl(n);for(int n=2;n<=4;n++)gen_spaces(n);assert(gl[2].size()==6&&gl[3].size()==168);assert(spaces[2].size()==5&&spaces[3].size()==16&&spaces[4].size()==67);auto q2=quotient2();auto q3=quotient3(q2);cerr<<"quotients2="<<q2.size()<<" quotients3="<<q3.size()<<"\n";auto Ds=extensions(q2),As=extensions(q3);gen_words(4);cerr<<"binary words="<<words.size()<<"\n";
 unordered_map<vector<U64>,vector<int>,VecHash> U;vector<vector<U64>>bh(Ds.size());vector<Vec>dg(Ds.size());for(int i=0;i<(int)Ds.size();i++){U[unary(Ds[i])].push_back(i);bh[i]=binsig(Ds[i]);dg[i]=min_gens(Ds[i]);}cerr<<"distinct unary D signatures="<<U.size()<<"\n";map<string,long long>C;int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):As.size();for(int ai=lo;ai<min(hi,(int)As.size());ai++){auto&A=As[ai];C["A"]++;auto it=U.find(unary(A));if(it==U.end())continue;C["unary-A"]++;auto b=binsig(A);Vec ag;for(int di:it->second){C["unary-pair"]++;if(b!=bh[di])continue;C["binary-pair"]++;auto&D=Ds[di];int f=mem_one(A,D,dg[di]);if(f<0){C["unknown-D-in-A"]++;continue;}if(!f){C["not-D-in-A"]++;cerr<<"PAIR "<<D.key()<<" "<<A.key()<<" DnotA\n";continue;}if(ag.empty())ag=min_gens(A);int e=mem_one(D,A,ag);if(e<0){C["unknown-A-in-D"]++;continue;}if(!e){C["not-A-in-D"]++;cerr<<"PAIR "<<D.key()<<" "<<A.key()<<" AnotD\n";continue;}C["equal-variety"]++;if(section(D,A))C["direct-section"]++;else{C["nondirect"]++;cerr<<"NONDIRECT "<<ai<<" "<<di<<" D="<<D.key()<<" A="<<A.key()<<"\n";}int p=mem_proper(A,D,dg[di]);if(p<0){C["unknown-critical"]++;continue;}if(p){C["not-critical"]++;cerr<<"PAIR "<<D.key()<<" "<<A.key()<<" proper\n";continue;}C["SUCCESS"]++;cout<<"SUCCESS ai="<<ai<<" di="<<di<<" D=";print_alg(D);cout<<" A=";print_alg(A);cout<<"\n";return 0;}if(ai%500==0){cerr<<"ai="<<ai<<" ";for(auto&[s,n]:C)cerr<<s<<":"<<n<<" ";cerr<<"\n";}}
 for(auto&[s,n]:C)if(s.find("unknown")==0&&n){cerr<<"INCOMPLETE: "<<s<<" "<<n<<"\n";return 2;}
 cout<<"range "<<lo<<" "<<min(hi,(int)As.size())<<" ";for(auto&[s,n]:C)cout<<s<<":"<<n<<" ";cout<<"\n";
}
