#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <fstream>
#include <cstdint>
#include <cstdlib>
#include <chrono>
#include <memory>
#include <bitset>
using namespace std;
#ifndef RANK
#define RANK 4
#endif
constexpr int powi(int a,int b){int x=1;while(b--)x*=a;return x;}
constexpr int R=RANK,P=3,Q=powi(P,R),T=Q-1,M=powi(9,R),MAXD=T+R;
using Vec=array<int,R>;using Row=array<uint8_t,MAXD>;using Caps=array<int,T>;
Vec v[T],res[Q];int code[T],ix[Q],sumtab[Q][Q],neg[Q];
int counts[T],highest[T],assigned[T],nocc=0;
vector<vector<int>> spaces;vector<vector<int>> contains[T];vector<int> limspace;
vector<int> in[T];int suse[10000];
int target=4*R+1;uint64_t nodes[T+1]{},leaves=0,fullnodes=0;ofstream out;
int mod(int x){x%=3;return x<0?x+3:x;}
int mod9(int x){x%=9;return x<0?x+9:x;}
int encode(Vec a,int p){int z=0;for(int j=R-1;j>=0;j--)z=z*p+a[j];return z;}
Vec decode(int k,int p){Vec a{};for(int j=0;j<R;j++){a[j]=k%p;k/=p;}return a;}
struct Basis{
 array<Row,T> rows{};array<bool,T> used{};int rank=0;
 bool add(Row a){for(int i=0;i<T;i++)if(a[i]){
  if(used[i]){int c=a[i];for(int j=i;j<MAXD;j++)a[j]=mod(a[j]-c*rows[i][j]);}
  else{int c=a[i];for(int j=i;j<MAXD;j++)a[j]=mod(c*a[j]);rows[i]=a;used[i]=1;rank++;return true;}
 }for(int j=T;j<MAXD;j++)if(a[j])return false;return true;}
 void set(int k,Vec b){Row a{};a[k]=1;for(int j=0;j<R;j++)a[T+j]=b[j];if(!add(a))abort();}
};
// Dirty means a partial use of a saturated (three-copy) class. A full class has
// residue and lift sum zero, hence is redundant in a subset-sum state.
struct Hull{
 bool present=false,dirty=false;Row rep{};vector<pair<int,Row>> dirs;
 void direction(Row a,int n){for(auto&[i,b]:dirs)if(a[i]){int c=a[i];for(int j=i;j<n;j++)a[j]=mod(a[j]-c*b[j]);}int i=0;while(i<n&&!a[i])i++;if(i==n)return;int c=a[i];for(int j=i;j<n;j++)a[j]=mod(c*a[j]);auto it=lower_bound(dirs.begin(),dirs.end(),i,[](const auto&u,int i){return u.first<i;});dirs.insert(it,{i,a});}
 void merge(const Hull&src,const Row&shift,int n,bool large){if(!src.present&&!src.dirty)return;if(src.dirty||large)dirty=true;if(large||!src.present)return;Row a{};for(int j=0;j<n;j++)a[j]=mod(src.rep[j]+shift[j]);if(!present){present=true;rep=a;dirs=src.dirs;return;}for(int j=0;j<n;j++)a[j]=mod(a[j]-rep[j]);direction(a,n);for(auto&d:src.dirs)direction(d.second,n);}
};
struct Sym{
 vector<int> free;array<Row,T> expr{};array<Hull,Q>S;
 Sym(const Basis&b){
  for(int k=0;k<T;k++)if(counts[k]&&!b.used[k])free.push_back(k);
  int f=free.size(),n=f+R;for(int j=0;j<f;j++)expr[free[j]][j]=1;
  for(int k=T-1;k>=0;k--)if(counts[k]&&b.used[k]){auto&a=expr[k];for(int j=0;j<R;j++)a[f+j]=b.rows[k][T+j];for(int i=k+1;i<T;i++)if(b.rows[k][i])for(int j=0;j<n;j++)a[j]=mod(a[j]-b.rows[k][i]*expr[i][j]);}
  S[0].present=true;
  for(int k=0;k<T;k++)if(counts[k]){
   auto old=S;for(int r=0;r<Q;r++)if(old[r].present||old[r].dirty)for(int c=1;c<=min(2,counts[k]);c++){
    int t=sumtab[r][c==1?code[k]:neg[code[k]]];Row sh{};for(int j=0;j<n;j++)sh[j]=mod(c*expr[k][j]);for(int j=0;j<R;j++)sh[f+j]=mod(sh[f+j]+(res[r][j]+c*v[k][j])/3);S[t].merge(old[r],sh,n,counts[k]==3);
   }
  }
 }
};
struct SmallBasis{vector<pair<int,Row>>rows;
 bool add(Row a,int f){int n=f+1+R;for(auto&[i,b]:rows)if(a[i]){int c=a[i];for(int j=i;j<n;j++)a[j]=mod(a[j]-c*b[j]);}int i=0;while(i<=f&&!a[i])i++;if(i>f){for(int j=f+1;j<n;j++)if(a[j])return false;return true;}int c=a[i];for(int j=i;j<n;j++)a[j]=mod(c*a[j]);auto it=lower_bound(rows.begin(),rows.end(),i,[](const auto&u,int i){return u.first<i;});rows.insert(it,{i,a});return true;}
};
int capSym(int k,int hi,const Sym&D,array<SmallBasis,4>&bs){int f=D.free.size();bool mixed=false;for(int c=1;c<=hi;c++){
 bs[c]=bs[c-1];if(c==3){if(mixed)return 2;continue;}
 int r=c==1?neg[code[k]]:code[k];const Hull&H=D.S[r];if(H.dirty)return c-1;if(!H.present)continue;mixed=true;
 for(auto&[pivot,a]:H.dirs){Row q{};for(int j=0;j<f;j++)q[j]=a[j];for(int j=0;j<R;j++)q[f+1+j]=mod(-a[f+j]);if(!bs[c].add(q,f))return c-1;}
 Row q{};for(int j=0;j<f;j++)q[j]=H.rep[j];q[f]=c;for(int j=0;j<R;j++)q[f+1+j]=mod(-H.rep[f+j]-(res[r][j]+c*v[k][j])/3);if(!bs[c].add(q,f))return c-1;
 }return hi;}
Basis expand(const Basis&b,const Sym&D,int k,const SmallBasis&s){Basis z=b;int f=D.free.size();for(auto&[pivot,a]:s.rows){Row r{};for(int j=0;j<f;j++)r[D.free[j]]=a[j];r[k]=a[f];for(int j=0;j<R;j++)r[T+j]=a[f+1+j];if(!z.add(r))abort();}return z;}
struct State{int lift=-1;bool dirty=false;};using DP=array<State,Q>;
int join(int a,int b){if(a==-1)return b;if(b==-1)return a;return a==b?a:-2;}
DP makeDP(const Basis&b){array<Vec,T>carry{};for(int i=T-1;i>=0;i--)if(counts[i]&&b.used[i])for(int j=0;j<R;j++){int x=b.rows[i][T+j];for(int k=i+1;k<T;k++)x-=b.rows[i][k]*carry[k][j];carry[i][j]=mod(x);}DP S{};S[0].lift=0;
 for(int k=0;k<T;k++)if(counts[k]){auto old=S;Vec L;for(int j=0;j<R;j++)L[j]=v[k][j]+3*carry[k][j];for(int r=0;r<Q;r++)if(old[r].lift!=-1||old[r].dirty)for(int c=1;c<=min(counts[k],2);c++){
  int t=sumtab[r][c==1?code[k]:neg[code[k]]];if(old[r].dirty||counts[k]==3)S[t].dirty=true;if(counts[k]==3||old[r].lift==-1)continue;
  int z=old[r].lift;if(z>=0){Vec a=decode(z,9);for(int j=0;j<R;j++)a[j]=mod9(a[j]+c*L[j]);z=encode(a,9);}S[t].lift=join(S[t].lift,z);
 }}return S;}
struct Force{bool fixed=false;Vec b{};};
int capDP(int k,int hi,const DP&S,array<Force,4>&fs){bool mixed=false;Force f;for(int c=1;c<=hi;c++){
 if(c==3){if(mixed)return 2;continue;}int r=c==1?neg[code[k]]:code[k];auto z=S[r];if(z.dirty||z.lift==-2)return c-1;if(z.lift>=0){mixed=true;Vec a=decode(z.lift,9);for(int j=0;j<R;j++)a[j]=mod(-c*((a[j]+c*v[k][j])/3));if(f.fixed&&a!=f.b)return c-1;f={true,a};}fs[c]=f;
 }return hi;}
void upd(int k,int c){counts[k]+=c;for(int i:in[k])suse[i]+=c;}
void dfs(int depth,int sum,const Basis&b,Caps cap){
 nodes[depth]++;if(sum==target){leaves++;for(int i=0;i<T;i++)out<<counts[i]<<(i==T-1?'\n':' ');out.flush();return;}
 int possible=0;for(int k=R;k<T;k++)if(cap[k]>0)possible+=cap[k];if(sum+possible<target)return;
 bool full=b.rank==nocc;DP S;unique_ptr<Sym>D;if(full){fullnodes++;S=makeDP(b);}else D=make_unique<Sym>(b);
 int chosen=-1,bestcap=-1,bestforced=-1;array<Force,4>chosenfs;array<SmallBasis,4>chosenbs;
 for(int k=R;k<T;k++)if(cap[k]>0){int hi=min(cap[k],target-sum);for(int i:in[k])hi=min(hi,limspace[i]-suse[i]);if(hi<0)abort();int u,f;
 if(full){array<Force,4>fs{};u=capDP(k,hi,S,fs);f=u>0&&fs[u].fixed;if(u>0&&(f>bestforced||(f==bestforced&&u>bestcap))){chosen=k;bestcap=u;bestforced=f;chosenfs=fs;}}
 else{array<SmallBasis,4>bs;u=capSym(k,hi,*D,bs);f=u>0?bs[u].rows.size():0;if(u>0&&(f>bestforced||(f==bestforced&&u>bestcap))){chosen=k;bestcap=u;bestforced=f;chosenbs=move(bs);}}
 possible-=cap[k]-u;cap[k]=u;if(sum+possible<target)return;
 }
 if(chosen<0)return;
 // A proper-subspace capacity bound: cap outside plus residual allowance inside.
 for(size_t i=0;i<spaces.size();i++){int c=0;for(int k:spaces[i])if(cap[k]>0)c+=cap[k];if(sum+possible-c+min(c,limspace[i]-suse[i])<target)return;}
 int low=max(0,target-sum-(possible-bestcap)),hi=min(bestcap,target-sum);cap[chosen]=-1;
 for(int c=hi;c>=low;c--){upd(chosen,c);if(c)nocc++;if(full){Basis nb=b;if(chosenfs[c].fixed)nb.set(chosen,chosenfs[c].b);dfs(depth+1,sum+c,nb,cap);}else{auto nb=expand(b,*D,chosen,chosenbs[c]);dfs(depth+1,sum+c,nb,cap);}if(c)nocc--;upd(chosen,-c);}
}
void init(){
 for(int i=0;i<Q;i++){res[i]=decode(i,3);Vec a=res[i];for(int j=0;j<R;j++)a[j]=mod(-a[j]);neg[i]=encode(a,3);for(int k=0;k<Q;k++){a=decode(k,3);for(int j=0;j<R;j++)a[j]=mod(a[j]+res[i][j]);sumtab[i][k]=encode(a,3);}}
 int z=0;for(int i=0;i<R;i++)code[z++]=powi(3,i);for(int i=1;i<Q;i++)if(find(code,code+R,i)==code+R)code[z++]=i;
 for(int k=0;k<T;k++){ix[code[k]]=k;v[k]=res[code[k]];for(int j=0;j<R;j++)if(v[k][j])highest[k]=j;}
 // Enumerate all proper linear subspaces by adjoining one vector, canonicalized by bitset.
 vector<bitset<Q>> all{bitset<Q>(1)};vector<int> dims{0};
 for(size_t i=0;i<all.size();i++)if(dims[i]<R-1){auto H=all[i];for(int x=1;x<Q;x++)if(!H[x]){auto J=H;for(int y=0;y<Q;y++)if(H[y]){J[sumtab[y][x]]=1;J[sumtab[y][neg[x]]]=1;}if(find(all.begin(),all.end(),J)==all.end()){all.push_back(J);dims.push_back(dims[i]+1);}}}
 for(size_t i=1;i<all.size();i++){int si=spaces.size();spaces.emplace_back();limspace.push_back(4*dims[i]);for(int x=1;x<Q;x++)if(all[i][x]){int k=ix[x];spaces.back().push_back(k);in[k].push_back(si);}}
 cerr<<"subspaces "<<spaces.size()<<'\n';
}
int A[R],filter[R];
void norms(int i,int hi){if(i<R){for(int a=hi;a>=1;a--)if(!filter[i]||filter[i]==a){A[i]=a;norms(i+1,a);}return;}
 Basis b;Caps cap{};int sum=0;for(int k=0;k<R;k++){upd(k,A[k]);b.set(k,Vec{});sum+=A[k];}nocc=R;for(int k=R;k<T;k++)cap[k]=A[highest[k]];
 auto start=chrono::steady_clock::now();auto old=leaves;dfs(R,sum,b,cap);cerr<<"norm";for(int j=0;j<R;j++)cerr<<' '<<A[j];cerr<<" leaves "<<leaves-old<<" total "<<leaves<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';for(int k=0;k<R;k++)upd(k,-A[k]);}
int main(int argc,char**argv){if(argc>1)target=atoi(argv[1]);out.open(argc>2?argv[2]:"rank.txt");if(!out)return 2;for(int i=0;i<R&&i+3<argc;i++)filter[i]=atoi(argv[i+3]);init();norms(0,3);cerr<<"fullnodes "<<fullnodes<<'\n';for(int i=0;i<=T;i++)cerr<<i<<' '<<nodes[i]<<'\n';}
