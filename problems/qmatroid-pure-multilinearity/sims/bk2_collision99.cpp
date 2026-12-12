// A99: rank-one collision obstruction for the a=3,b=4 near-invariant flag.
// Input: the residual B rows from bk2_census92.cpp. Output: per-B raw counts.
// Matrices packed by columns; the trace pairing is entrywise.
#include <bits/stdc++.h>
#include <omp.h>
using namespace std; using M=uint16_t; using U=uint32_t; using W=uint64_t;
const M I=33825,E=33,F=33792;
int ev(M a,int v){int x=0;for(int j=0;j<4;j++)if(v>>j&1)x^=(a>>(4*j))&15;return x;}
M tr(M a){M c=0;for(int j=0;j<4;j++)for(int i=0;i<4;i++)if(a>>(4*j+i)&1)c|=1<<(4*i+j);return c;}
M mul(M a,M b){M c=0;for(int j=0;j<4;j++)c|=ev(a,(b>>(4*j))&15)<<(4*j);return c;}
M inv(M a){M c=0;for(int p=1;p<16;p++){int q=ev(a,p);if(__builtin_popcount(q)==1)c|=p<<(4*__builtin_ctz(q));}return c;}
int rankm(M a){int r=0;for(int v=1;v<16;v++)r+=ev(a,v)==0;return 4-__builtin_ctz(r+1);}
int dot(M a,M b){return __builtin_parity(unsigned(a&b));}
int block(M a,int k){a >>= 10*k;return (a&3)|((a>>2)&12);}
int span3(int a,int b,int c){return 1|(1<<a)|(1<<b)|(1<<c)|(1<<(a^b))|(1<<(a^c))|(1<<(b^c))|(1<<(a^b^c));}
bool allowed(int a,int b,int c){int m=span3(a,b,c);return (m>>9&1)||m==(1|(1<<6)|(1<<11)|(1<<13));}
U key(M a,M b){array<M,6> s={a,M(a^I),b,M(b^I),M(a^b),M(a^b^I)};sort(s.begin(),s.end());M u=s[0],v=0;for(M x:s)if(x!=u&&x!=(u^I)){v=x;break;}assert(v);return U(u)<<16|v;}
vector<M> gl; M iv[65536]; int rk[65536]; unordered_map<U,int> types;
// Explicit independent check: form the 15 rank-one words of S=R^perp.
M outer(int q,int a){M m=0;for(int j=0;j<4;j++)if(a>>j&1)m|=q<<(4*j);return m;}
bool direct(M a,M b,M c,M d){
 set<M> ds;
 for(int q=1;q<16;q++){int n=0;for(int p=1;p<16;p++){M z=outer(q,p);if(!dot(a,z)&&!dot(b,z)&&!dot(c,z)){ds.insert(z);n++;}}assert(n==1);}
 assert(ds.size()==15);
 for(M z:ds)if(ds.count(z^d))return false;
 return true;
}
struct Counts{array<long long,7> all{}, pass1{}, pass2{}, both{};long long crosschecks=0;};
Counts work(const array<M,3>& bb){
 vector<M> good;array<M,16> piv{};
 for(M a:gl)if(!dot(a,E)&&!dot(a,F)&&!dot(a,bb[0])&&!dot(a,bb[1])&&!dot(a,bb[2])){
  good.push_back(a);M x=a;while(x){int h=31-__builtin_clz(unsigned(x));if(piv[h])x^=piv[h];else{piv[h]=x;break;}}
 }
 assert(good.size()==664);
 // Span has dimension 11 and lies in B^perp, hence equals B^perp.
 // Strictly increasing pivot indices make coordinate order agree with packed order.
 for(int h=0;h<16;h++)if(piv[h])for(int j=h+1;j<16;j++)if(piv[j]>>h&1)piv[j]^=piv[h];
 vector<M> val{0};for(M a:piv)if(a){int n=val.size();for(int i=0;i<n;i++)val.push_back(val[i]^a);}assert(val.size()==2048&&is_sorted(val.begin(),val.end()));
 array<int,65536> idx;idx.fill(-1);for(int i=0;i<2048;i++)idx[val[i]]=i;
 vector<int> g;array<uint8_t,2048> ok{},u{},v{};for(int i=0;i<2048;i++){u[i]=block(val[i],0);v[i]=block(val[i],1);assert(((u[i]^(u[i]>>3))&1)==0&&((v[i]^(v[i]>>3))&1)==0);}
 for(M a:good){int i=idx[a];assert(i>0);ok[i]=1;g.push_back(i);}
 // S_a = {c : c,c+a are both invertible}; membership of four words
 // c,c+a,c+b,c+a+b equals intersection of S_a,S_b,S_(a+b).
 vector<array<W,32>> mask(2048);for(int a:g)for(int c:g)if(ok[a^c])mask[a][c>>6]|=W(1)<<(c&63);
 array<array<W,32>,11> zero{};for(int i=0;i<2048;i++)for(int p=0;p<11;p++)if(!(i>>p&1))zero[p][i>>6]|=W(1)<<(i&63);
 Counts out;long long n=0;
 for(size_t ia=0;ia<g.size();ia++){int a=g[ia],ha=31-__builtin_clz(unsigned(a));M aa=val[a];
  for(size_t ib=ia+1;ib<g.size();ib++){int b=g[ib];if((a^b)<b||!ok[a^b])continue;int hb=31-__builtin_clz(unsigned(b));assert(hb>ha);M bn=mul(val[b],iv[aa]);
   // Unique c is the least element of its coset and c>b. With distinct
   // highest pivots, minimality is equivalent to zero in those two bits.
   for(int w=b>>6;w<32;w++){
    W m=mask[a][w]&mask[b][w]&mask[a^b][w]&zero[ha][w]&zero[hb][w];
    if(w==(b>>6)){int q=b&63;if(q==63)m=0;else m&=(~W(0)<<(q+1));}
    while(m){int c=(w<<6)+__builtin_ctzll(m);m&=m-1;assert(c>b&&c<(c^a)&&c<(c^b)&&c<(c^a^b));int t=types.at(key(bn,mul(val[c],iv[aa])));bool p=allowed(u[a],u[b],u[c]),q=allowed(v[a],v[b],v[c]);out.all[t]++;out.pass1[t]+=p;out.pass2[t]+=q;out.both[t]+=p&&q;
     // Check the geometric predicate directly on a deterministic sample.
     if(n++%257==0){assert(p==direct(aa,val[b],val[c],E));assert(q==direct(aa,val[b],val[c],F));out.crosschecks+=2;}
    }
   }
  }
 }
 return out;
}
int main(int argc,char**argv){assert(argc==4);for(int a=0;a<65536;a++)if((rk[a]=rankm(a))==4)gl.push_back(a),iv[a]=inv(a);assert(gl.size()==20160);
 vector<pair<M,M>> reps={{4698,9135},{4698,9149},{4698,9644},{4698,10141},{4698,10158},{4699,9189},{4699,9686}};vector<int> expected={7840,23520,35280,840,5880,2352,20160};
 for(int t=0;t<7;t++){auto [a0,b0]=reps[t];vector<M> r={I,a0,b0,M(I^a0),M(I^b0),M(a0^b0),M(I^a0^b0)};size_t old=types.size();for(M m:r){M a=0,b=0;for(M x:r)if(x!=m){M y=mul(x,iv[m]);if(!a)a=y;else if(y!=a&&y!=(a^I)){b=y;break;}}for(M g:gl){U k=key(mul(mul(g,a),iv[g]),mul(mul(g,b),iv[g]));auto [it,fresh]=types.emplace(k,t);assert(it->second==t);}}assert(types.size()-old==(size_t)expected[t]);}assert(types.size()==95872);
 ifstream in(argv[1]);assert(in);vector<array<M,3>> B;M a,b,c;while(in>>a>>b>>c)B.push_back({a,b,c});assert(B.size()==3177);
 int start=atoi(argv[2]),end=atoi(argv[3]);assert(0<=start&&start<=end&&end<=3177);vector<Counts> out(end-start);
 #pragma omp parallel for schedule(dynamic)
 for(int i=start;i<end;i++){out[i-start]=work(B[i]);if(i%100==0){
  #pragma omp critical
  {cerr<<"row "<<i<<"\n";}}}
 for(int i=start;i<end;i++){const auto &s=out[i-start];cout<<i;for(int t=0;t<7;t++)cout<<" "<<s.all[t]<<" "<<s.pass1[t]<<" "<<s.pass2[t]<<" "<<s.both[t];cout<<" "<<s.crosschecks<<"\n";}
}
