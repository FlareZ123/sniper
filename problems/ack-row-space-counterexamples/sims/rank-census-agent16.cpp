#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
using I=int64_t;
using Clock=chrono::steady_clock;
int n;
int eidx[12][12];
void init(int m){n=m;int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)eidx[i][j]=eidx[j][i]=k++;}
array<unsigned,12> rows(U key){array<unsigned,12> a{};for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(key>>eidx[i][j]&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
// Isomorphism-invariant equitable partition, with deterministic signatures and
// exact minimum over every permutation inside final cells. Skip permutations
// interchanging twins, as they produce identical adjacency keys.
U canon(U key){
 auto a=rows(key);
 array<int,12> col{},nc{},ord{};int k=1;
 array<U,12> sig{};
 for(int it=0;it<n;it++){
  for(int i=0;i<n;i++){
   U s=0;for(unsigned b=a[i];b;b&=b-1){int j=__builtin_ctz(b);s+=U(1)<<(4*col[j]);}
   sig[i]=s|(U(col[i])<<48);ord[i]=i;
  }
  sort(ord.begin(),ord.begin()+n,[&](int i,int j){return sig[i]<sig[j];});
  int kk=1;nc[ord[0]]=0;for(int i=1;i<n;i++){if(sig[ord[i]]!=sig[ord[i-1]])++kk;nc[ord[i]]=kk-1;}
  col=nc;if(kk==k)break;k=kk;
 }
 array<unsigned,12> cell{};for(int i=0;i<n;i++)cell[col[i]]|=1u<<i;
 array<int,12> p{};array<int,12> at{};int t=0;for(int j=0;j<k;j++)for(int c=0;c<__builtin_popcount(cell[j]);c++)at[t++]=j;
 U best=~U(0);
 auto dfs=[&](auto&&self,int t,unsigned used,U val)->void{
  if(val>=best)return;
  if(t==n){best=val;return;}
  unsigned opts=cell[at[t]]&~used;
  while(opts){int i=__builtin_ctz(opts);opts&=opts-1;
   unsigned tmp=opts;while(tmp){int j=__builtin_ctz(tmp);tmp&=tmp-1;if(((a[i]^a[j])&~((1u<<i)|(1u<<j)))==0)opts&=~(1u<<j);}
   p[t]=i;U v=val;for(int j=0;j<t;j++)if(a[i]>>p[j]&1)v|=U(1)<<eidx[j][t];self(self,t+1,used|(1u<<i),v);
  }
 };
 dfs(dfs,0,0,0);assert(best!=~U(0));return best;
}
vector<U> generate(int m,const vector<U>&prev){init(m);unordered_set<U> seen;seen.reserve(prev.size()*4+10);for(U g:prev)for(U s=0;s<(U(1)<<(n-1));s++)seen.insert(canon(g|(s<<((n-1)*(n-2)/2))));vector<U> v(seen.begin(),seen.end());sort(v.begin(),v.end());return v;}
// Fraction-free Gauss-Jordan. All operations exact; explicit AB=dI check.
bool inverse(const array<unsigned,12>&a,I B[12][12],I&d){I M[12][24]{};for(int i=0;i<n;i++){for(int j=0;j<n;j++)M[i][j]=a[i]>>j&1;M[i][n+i]=1;}
 I prev=1;
 for(int k=0;k<n;k++){
  int p=k;while(p<n&&M[p][k]==0)p++;if(p==n)return false;if(p!=k)for(int j=0;j<2*n;j++)swap(M[p][j],M[k][j]);
  I z=M[k][k];for(int i=0;i<n;i++)if(i!=k){I x=M[i][k];for(int j=0;j<2*n;j++)if(j!=k){I w=z*M[i][j]-x*M[k][j];assert(w%prev==0);M[i][j]=w/prev;}M[i][k]=0;}
  prev=z;
 }
 d=abs(prev);for(int i=0;i<n;i++)for(int j=0;j<n;j++)B[i][j]=(prev>0?1:-1)*M[i][j+n];
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){I x=0;for(int k=0;k<n;k++)if(a[i]>>k&1)x+=B[k][j];assert(x==(i==j?d:0));}
 return true;
}
struct Stats{U nonsingular=0,universal=0,search=0,nodes=0,witness=0,maxiso=0;};
using Bits=vector<U>;
int pop(const Bits&x){int s=0;for(U v:x)s+=__builtin_popcountll(v);return s;}
bool satdfs(const vector<Bits>& clauses,const vector<Bits>&bad,const Bits&avail,const Bits&chosen,Stats&st,Bits&solution){
 st.nodes++;int best=-1,k=1<<30;Bits opts;
 for(int j=0;j<(int)clauses.size();j++){
  bool covered=false;int count=0;for(int w=0;w<(int)avail.size();w++){if(clauses[j][w]&chosen[w]){covered=true;break;}count+=__builtin_popcountll(clauses[j][w]&avail[w]);}
  if(covered)continue;if(count==0)return false;if(count<k){k=count;best=j;if(k==1)break;}
 }
 if(best<0){solution=chosen;return true;}
 for(int w=0;w<(int)avail.size();w++){U p=clauses[best][w]&avail[w];while(p){int b=__builtin_ctzll(p);p&=p-1;int i=64*w+b;Bits aa=avail,cc=chosen;for(int l=0;l<(int)aa.size();l++)aa[l]&=~bad[i][l];aa[w]&=~(U(1)<<b);cc[w]|=U(1)<<b;if(satdfs(clauses,bad,aa,cc,st,solution))return true;}}
 return false;
}
bool examine(U key,Stats&st){auto a=rows(key);I B[12][12],d;if(!inverse(a,B,d))return false;st.nonsingular++;
 int N=1<<n;vector<array<I,12>> W(N);vector<I> Q(N);vector<int> iso,non;vector<bool> base(N);base[0]=true;for(int i=0;i<n;i++)base[a[i]]=true;
 for(int x=1;x<N;x++){int bit=__builtin_ctz(x),y=x&(x-1);for(int j=0;j<n;j++)W[x][j]=W[y][j]+B[bit][j];Q[x]=Q[y]+2*W[y][bit]+B[bit][bit];if(Q[x])non.push_back(x);else if(!base[x])iso.push_back(x);}
 st.maxiso=max(st.maxiso,U(iso.size()));int k=iso.size(),words=(k+63)/64;vector<Bits> clauses;
 auto conflict=[&](int x,int y){I z=0;while(y){int j=__builtin_ctz(y);y&=y-1;z+=W[x][j];}return z!=0&&z!=d;};
 for(int x:non){Bits c(words);int count=0;for(int i=0;i<k;i++)if(conflict(x,iso[i])){c[i/64]|=U(1)<<(i%64);count++;}if(!count){st.universal++;return false;}clauses.push_back(move(c));}
 st.search++;
 sort(clauses.begin(),clauses.end(),[](auto&a,auto&b){return pop(a)<pop(b);});
 vector<Bits> small;for(auto&c:clauses){bool redundant=false;for(auto&s:small){bool subset=true;for(int i=0;i<words;i++)if(s[i]&~c[i]){subset=false;break;}if(subset){redundant=true;break;}}if(!redundant)small.push_back(move(c));}
 vector<Bits> bad(k,Bits(words));for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(conflict(iso[i],iso[j])){bad[i][j/64]|=U(1)<<(j%64);bad[j][i/64]|=U(1)<<(i%64);}
 Bits avail(words,~U(0)),chosen(words),solution;if(k%64)avail.back()=(U(1)<<(k%64))-1;
 if(!satdfs(small,bad,avail,chosen,st,solution))return false;
 for(int i=0;i<k;i++)if(!(solution[i/64]>>(i%64)&1)){bool good=true;for(int j=0;j<words;j++)if(solution[j]&bad[i][j]){good=false;break;}if(good)solution[i/64]|=U(1)<<(i%64);}
 st.witness++;cout<<"WITNESS rank "<<n<<" base "<<key<<" denominator "<<d<<" masks";for(int i=0;i<n;i++)cout<<" "<<a[i];cout<<" extras";for(int i=0;i<k;i++)if(solution[i/64]>>(i%64)&1)cout<<" "<<iso[i];cout<<endl;return true;
}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):8,minn=argc>2?atoi(argv[2]):2;string prefix=argc>3?argv[3]:"/tmp/ack-census-";assert(maxn>=2&&maxn<=9&&minn>=2&&minn<=maxn);vector<U> v={0};auto start=Clock::now();
 const U known[]={1,1,2,4,11,34,156,1044,12346,274668};
 for(int r=2;r<=maxn;r++){
  init(r);string f=prefix+to_string(r)+".bin";ifstream in(f,ios::binary);if(in){in.seekg(0,ios::end);v.resize(in.tellg()/sizeof(U));in.seekg(0);in.read((char*)v.data(),v.size()*sizeof(U));assert(in);}else{v=generate(r,v);ofstream out(f,ios::binary);out.write((char*)v.data(),v.size()*sizeof(U));}
  assert(v.size()==known[r]&&is_sorted(v.begin(),v.end())&&adjacent_find(v.begin(),v.end())==v.end());
  cout<<"generated "<<r<<" count "<<v.size()<<" seconds "<<chrono::duration<double>(Clock::now()-start).count()<<endl;
  if(r<minn)continue;Stats s;U t=0;for(U g:v){examine(g,s);if(++t%10000==0)cout<<"progress "<<r<<" "<<t<<" search "<<s.search<<" nodes "<<s.nodes<<endl;}
  cout<<"RANK "<<r<<" bases "<<v.size()<<" nonsingular "<<s.nonsingular<<" universal "<<s.universal<<" search "<<s.search<<" nodes "<<s.nodes<<" witness "<<s.witness<<" maxiso "<<s.maxiso<<" seconds "<<chrono::duration<double>(Clock::now()-start).count()<<endl;
 }
}
