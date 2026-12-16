#include <bits/stdc++.h>
using namespace std;
using I=int64_t;
struct V { I a=0,b=0,c=0,d=0; V operator+(V v)const{return {a+v.a,b+v.b,c+v.c,d+v.d};} V operator-(V v)const{return {a-v.a,b-v.b,c-v.c,d-v.d};} V&operator+=(V v){a+=v.a;b+=v.b;c+=v.c;d+=v.d;return *this;} bool zero()const{return !(a||b||c||d);} bool operator==(V v)const{return a==v.a&&b==v.b&&c==v.c&&d==v.d;} };
V X(V v){return {-v.d,v.a,v.b-3*v.d,v.c};}
V minusXi(V v){return {-v.b,3*v.a-v.c,-v.d,v.a};}
V atom[27][27];
uint64_t hashv(V v){return uint64_t(v.a)+uint64_t(v.b)*0xa3b195354a39b70dULL+uint64_t(v.c)*0x9e3779b97f4a7c15ULL+uint64_t(v.d)*0xd6e8feb86659fd93ULL;}
const uint32_t orig[]={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
using Row=vector<int>;
struct HashR { size_t operator()(Row const& v)const {size_t h=0;for(int x:v)h=h*1000003+x+1;return h;} };
struct Problem { int q,N; vector<int> adj,clq,pc; vector<V> F,XF; vector<array<I,8>> lo,hi; vector<int> cnt; uint64_t checked=0,passed=0,probes=0,collisions=0; int dirs[8][4]={{55,0,-21,0},{0,55,0,-21},{21,0,-55,0},{0,21,0,-55},{55,55,-21,-21},{55,-55,-21,21},{21,21,-55,-55},{21,-21,-55,55}};
 I eval(V a,int d){return dirs[d][0]*a.a+dirs[d][1]*a.b+dirs[d][2]*a.c+dirs[d][3]*a.d;}
 void init(vector<int> a){adj=a;q=a.size();N=1<<q;F.resize(N);XF.resize(N);lo.resize(N);hi.resize(N);cnt.resize(N);pc.resize(N);clq.clear();vector<char> good(N);good[0]=1;for(int s=0;s<N;s++){if(s){int u=s&(s-1),v=__builtin_ctz(s);good[s]=good[u]&&!(u&~adj[v]);pc[s]=pc[u]+1;}else pc[s]=0;if(good[s])clq.push_back(s);}}
 bool solve(Row const& row){checked++;fill(F.begin(),F.end(),V{});for(int s:clq){int k=0;for(int a:row)k+=(s&a)==s;F[s]=atom[pc[s]][k];}for(int b=1;b<N;b<<=1)for(int j=0;j<N;j+=2*b)for(int k=0;k<b;k++)F[j+b+k]+=F[j+k];V T=minusXi(F[N-1]);for(int i=0;i<N;i++){XF[i]=X(F[i]);for(int d=0;d<8;d++)lo[i][d]=hi[i][d]=eval(F[i],d);}for(int b=1;b<N;b<<=1)for(int j=0;j<N;j+=2*b)for(int k=0;k<b;k++)for(int d=0;d<8;d++){lo[j+k][d]=min(lo[j+k][d],lo[j+k+b][d]);hi[j+k][d]=max(hi[j+k][d],hi[j+k+b][d]);}
 vector<int> good;for(int I=0;I<N;I++){V t=T-XF[I];bool ok=true;for(int d=0;d<8;d++){int64_t z=eval(t,d);if(z<2*lo[I][d]||z>2*hi[I][d]){ok=false;break;}}if(ok)good.push_back(I);}if(good.empty())return false;passed++;
 unordered_map<uint64_t,vector<int>> mp;mp.reserve(N*2);for(int i=0;i<N;i++)mp[hashv(F[i])].push_back(i);
 for(int I:good){V t=T-XF[I];int U=(N-1)^I;for(int Z=U;;Z=(Z-1)&U){int A=I|Z;V z=t-F[A];bool ok=true;for(int d=0;d<8;d++){int64_t w=eval(z,d);if(w<lo[I][d]||w>hi[I][d]){ok=false;break;}}if(ok){probes++;auto it=mp.find(hashv(z));if(it!=mp.end())for(int B:it->second){collisions++;if((A&B)==I&&F[B]==z){cout<<"FOUND rows ";for(int a:row)cout<<a<<",";cout<<A<<","<<B<<" adj ";for(int a:adj)cout<<a<<",";cout<<"\n";return true;}}}if(!Z)break;}}
 return false;
 }
};
int del(int a,int d){return (a&((1<<d)-1))|((a>>(d+1))<<d);}
vector<Row> orbit(){
 vector<int> E;Row R;for(int i=0;i<13;i++)E.push_back(orig[14+i]>>14);for(int i=0;i<14;i++)R.push_back(orig[i]>>14);sort(R.begin(),R.end());
 vector<Row> states{R};unordered_set<Row,HashR> seen{R};set<vector<int>> deg;
 for(size_t t=0;t<states.size();t++){
  R=states[t]; vector<int> ds;for(int a:R)ds.push_back(13+__builtin_popcount((unsigned)a));for(int j=0;j<13;j++){int d=__builtin_popcount((unsigned)E[j]);for(int a:R)d+=(a>>j)&1;ds.push_back(d);}sort(ds.begin(),ds.end());deg.insert(ds);
  for(int i=0;i<14;i++)for(int j=0;j<i;j++){
   int D=R[i]^R[j]; vector<int> c;
   while(D){int U=D&-D,F=U;D^=U;while(F){int v=__builtin_ctz(F);F&=F-1;int W=E[v]&D;D^=W;F|=W;U|=W;}c.push_back(U);}
   if(c.size()<2)continue;
   // A global flip exchanges the two rows, so fix the last component.
   for(int m=1;m<(1<<(c.size()-1));m++){int S=0;for(size_t k=0;k<c.size();k++)if(m>>k&1)S|=c[k];Row T=R;T[i]^=S;T[j]^=S;sort(T.begin(),T.end());if(seen.insert(T).second)states.push_back(T);}
  }
 }
 cerr<<"ORBIT "<<states.size()<<" degree_sequences="<<deg.size()<<"\n";assert(states.size()==130&&deg.size()==17);
 // Independently verify the full polynomial, not just the residue, by exact exterior clique expansion.
 for(auto const& rows:states){vector<long long> C(28);for(int s=0;s<(1<<13);s++){
   bool ok=true;for(int z=s;z;z&=z-1){int v=__builtin_ctz(z);if((z&(z-1))&~E[v]){ok=false;break;}}if(!ok)continue;
   int k=0,j=__builtin_popcount((unsigned)s);for(int a:rows)k+=(s&a)==s;long long bin=1;for(int h=0;h<=k;h++){C[j+h]+=bin;bin=bin*(k-h)/(h+1);}
  }vector<long long> expected={1,27,221,797,1839,3356,4533,4583,3561,2167,1028,366,91,14,1};expected.resize(28);assert(C==expected);}
 return states;
}
int main(int argc,char**argv){atom[0][0]={1,0,0,0};for(int k=1;k<27;k++)atom[0][k]=atom[0][k-1]+X(atom[0][k-1]);for(int s=1;s<27;s++)for(int k=0;k<27;k++)atom[s][k]=X(atom[s-1][k]);vector<Row> states=orbit();int begin=argc>1?atoi(argv[1]):-1,end=argc>2?atoi(argv[2]):13;for(int d=begin;d<end;d++){vector<int> E;for(int i=0;i<13;i++)if(i!=d)E.push_back(d<0?orig[14+i]>>14:del(orig[14+i]>>14,d));unordered_set<Row,HashR> bases;for(auto a:states){if(d>=0)for(int &x:a)x=del(x,d);for(int i=0;i<14;i++)for(int j=i+1;j<14;j++){if(d<0){for(int k=j+1;k<14;k++){Row b;for(int l=0;l<14;l++)if(l!=i&&l!=j&&l!=k)b.push_back(a[l]);bases.insert(b);}}else{Row b;for(int l=0;l<14;l++)if(l!=i&&l!=j)b.push_back(a[l]);bases.insert(b);}}}cerr<<"d="<<d<<" bases="<<bases.size()<<"\n";Problem p;p.init(E);for(auto const& b:bases){if(p.solve(b))return 1;}cerr<<"DONE d="<<d<<" checked="<<p.checked<<" passed="<<p.passed<<" probes="<<p.probes<<" collisions="<<p.collisions<<"\n";}}
