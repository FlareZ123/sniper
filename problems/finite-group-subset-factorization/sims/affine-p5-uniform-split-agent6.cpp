// Exact uniform-middle obstruction, Agent6, 2026-12-02. C++17.
#include <bits/stdc++.h>
using namespace std;
using M=array<int,4>; using V=array<int,2>; using Row=array<int,32>;
int N=0; int mod(int a){a%=5;return a<0?a+5:a;} int inv[5]={0,1,3,2,4};
M mm(M a,M b){return {mod(a[0]*b[0]+a[1]*b[2]),mod(a[0]*b[1]+a[1]*b[3]),mod(a[2]*b[0]+a[3]*b[2]),mod(a[2]*b[1]+a[3]*b[3])};}
M mi(M a){return {a[3],mod(-a[1]),mod(-a[2]),a[0]};}
vector<M> H; int mt[24][24],it[24]; mt19937_64 rng(20261202);
void init(){M I={1,0,0,1},a={0,1,4,0},b={0,2,2,0};set<M> Q={I};for(int c=0;c<8;c++){auto T=Q;for(auto u:T)for(auto v:{a,b})Q.insert(mm(u,v));}assert(Q.size()==8);H.push_back(I);for(int i=0;i<625;i++){int j=i;M m;for(int k=3;k>=0;k--){m[k]=j%5;j/=5;}if(m==I||mod(m[0]*m[3]-m[1]*m[2])!=1)continue;bool ok=1;for(auto q:Q)if(!Q.count(mm(mm(m,q),mi(m))))ok=0;if(ok)H.push_back(m);}assert(H.size()==24);for(int i=0;i<24;i++){it[i]=find(H.begin(),H.end(),mi(H[i]))-H.begin();for(int j=0;j<24;j++)mt[i][j]=find(H.begin(),H.end(),mm(H[i],H[j]))-H.begin();}}
struct Basis{array<Row,32> rows{};array<bool,32> used{};int rank=0;void reduce(Row &r){for(int i=0;i<N;i++)if(used[i]&&r[i]){int k=r[i];for(int j=i;j<N;j++)r[j]=mod(r[j]-k*rows[i][j]);}}bool add(Row r){reduce(r);int i=0;while(i<N&&!r[i])i++;if(i==N)return false;int k=inv[r[i]];for(int j=i;j<N;j++)r[j]=mod(k*r[j]);rows[i]=r;used[i]=1;rank++;return true;}};
Row sub(Row a,const Row&b){for(int i=0;i<N;i++)a[i]=mod(a[i]-b[i]);return a;}
void coeff(Row&r,int offset,int h){r[offset]=mod(r[offset]+H[h][0]);r[offset+1]=mod(r[offset+1]+H[h][1]);}
long long tested=0, viable=0, nodes=0, zero=0; array<long long,33> dims{};
long long solutions=0;set<array<int,24>> unique_f;vector<pair<pair<int,int>,vector<vector<int>>>> tiling_data;
int check_f(const array<int,24>&f,const vector<int>&K,const vector<V>&right);
bool solve(const vector<vector<int>>& middle,const vector<int>&K,vector<V>&translations,vector<V>&right){
 int wbase=21;N=29;array<Row,24> f{};for(int h=3;h<24;h++)f[h][h-3]=1;
 Basis constraint;vector<Row> differences;for(int g=0;g<24;g++){array<Row,5> r;for(int j=0;j<5;j++){r[j]=f[mt[g][K[j]]];if(j)coeff(r[j],wbase+2*(j-1),g);}Row sum{};for(auto&a:r)for(int i=0;i<N;i++)sum[i]=mod(sum[i]+a[i]);constraint.add(sum);for(int j=0;j<5;j++)for(int k=0;k<j;k++)differences.push_back(sub(r[j],r[k]));}
 tested++;set<Row> uniq;for(Row r:differences){constraint.reduce(r);int i=0;while(i<N&&!r[i])i++;if(i==N){zero++;return false;}int k=inv[r[i]];for(int j=i;j<N;j++)r[j]=mod(k*r[j]);uniq.insert(r);}viable++;
 vector<Row> forms(uniq.begin(),uniq.end());Basis chosen;vector<Row> independent;
 sort(forms.begin(),forms.end(),[](const Row&a,const Row&b){return count_if(a.begin(),a.end(),[](int x){return x!=0;})<count_if(b.begin(),b.end(),[](int x){return x!=0;});});
 for(Row r:forms)if(chosen.add(r))independent.push_back(r);int d=independent.size();dims[d]++; 
 array<Row,32> br{};array<array<int,32>,32> tags{};array<bool,32> use{};
 for(int k=0;k<d;k++){Row r=independent[k];array<int,32> t{};t[k]=1;for(int i=0;i<N;i++)if(use[i]&&r[i]){int c=r[i];for(int j=i;j<N;j++)r[j]=mod(r[j]-c*br[i][j]);for(int j=0;j<d;j++)t[j]=mod(t[j]-c*tags[i][j]);}int i=0;while(i<N&&!r[i])i++;assert(i<N);int c=inv[r[i]];for(int j=i;j<N;j++)r[j]=mod(c*r[j]);for(int j=0;j<d;j++)t[j]=mod(c*t[j]);br[i]=r;tags[i]=t;use[i]=1;}
 vector<vector<array<int,32>>> buckets(d);for(Row r:forms){array<int,32> c{};for(int i=0;i<N;i++)if(r[i]){assert(use[i]);int v=r[i];for(int j=i;j<N;j++)r[j]=mod(r[j]-v*br[i][j]);for(int j=0;j<d;j++)c[j]=mod(c[j]+v*tags[i][j]);}int k=d-1;while(k>=0&&!c[k])k--;assert(k>=0);buckets[k].push_back(c);}
 array<int,32> val{};
 auto report=[&]()->bool{
 vector<Row> eq;for(int i=0;i<N;i++)if(constraint.used[i])eq.push_back(constraint.rows[i]);for(int i=0;i<d;i++){Row r=independent[i];r[N]=val[i];eq.push_back(r);}int rank=0;vector<int> piv;for(int i=0;i<N;i++){int k=rank;while(k<(int)eq.size()&&!eq[k][i])k++;if(k==(int)eq.size())continue;swap(eq[k],eq[rank]);int v=inv[eq[rank][i]];for(int j=i;j<=N;j++)eq[rank][j]=mod(v*eq[rank][j]);for(int q=0;q<(int)eq.size();q++)if(q!=rank&&eq[q][i]){int c=eq[q][i];for(int j=i;j<=N;j++)eq[q][j]=mod(eq[q][j]-c*eq[rank][j]);}piv.push_back(i);rank++;}for(int q=rank;q<(int)eq.size();q++)assert(!eq[q][N]);assert(rank==N);array<int,32>x{};for(int i=0;i<rank;i++)x[piv[i]]=eq[i][N];
 array<int,24> ff{};for(int h=3;h<24;h++)ff[h]=x[h-3];right.clear();right.push_back({0,0});for(int j=1;j<5;j++)right.push_back({x[wbase+2*(j-1)],x[wbase+2*(j-1)+1]});for(int g=0;g<24;g++){set<int>s;for(int j=0;j<5;j++){int t=ff[mt[g][K[j]]]+H[g][0]*right[j][0]+H[g][1]*right[j][1];s.insert(mod(t));}assert(s.size()==5);}solutions++;if(unique_f.insert(ff).second){cout<<"F ";for(int v:ff)cout<<v;cout<<" K";for(int k:K)cout<<" "<<k;cout<<" w";for(auto v:right)cout<<" "<<v[0]<<v[1];cout<<"\n";if(check_f(ff,K,right))return true;}return false;
 };
 function<bool(int)> dfs=[&](int k){if(k==d)return report();nodes++;for(int v=1;v<=(k==0?1:4);v++){val[k]=v;bool ok=1;for(auto &a:buckets[k]){int s=0;for(int j=0;j<=k;j++)s+=a[j]*val[j];if(s%5==0){ok=0;break;}}if(ok&&dfs(k+1))return true;}return false;};
 return dfs(0);
}

// A final middle factor of size 2 would give a perfect matching of H
// by edges h--hd with equal f(h)-ell(hu), for some d!=1,u in V.
// A final middle factor of size 4 gives a projection tiling T P=H,
// |T|=6,|P|=4, and f(td)-f(t)=ell(t e_d) for every t in T,d in P.
struct Split4 {array<int,4>P;array<int,6>T;};vector<Split4> split4;
void init_split4(){const int full=(1<<24)-1;for(int a=1;a<24;a++)for(int b=a+1;b<24;b++)for(int c=b+1;c<24;c++){array<int,4>P={0,a,b,c};array<int,24>tile{};for(int t=0;t<24;t++)for(int d:P)tile[t]|=1<<mt[t][d];array<int,6>T{};function<void(int,int)> rec=[&](int used,int n){if(used==full){assert(n==6);split4.push_back({P,T});return;}int h=__builtin_ctz(full^used);for(int t=0;t<24;t++)if((tile[t]>>h&1)&&!(tile[t]&used)){T[n]=t;rec(used|tile[t],n+1);}};rec(0,0);}assert(split4.size()==16896);}
int check_f(const array<int,24>&f,const vector<int>&K,const vector<V>&right){
 const int full=(1<<24)-1;
 for(int ux=0;ux<5;ux++)for(int uy=0;uy<5;uy++){
  array<int,24> ff{};for(int h=0;h<24;h++)ff[h]=mod(f[h]-H[h][0]*ux-H[h][1]*uy);
  for(int d=1;d<24;d++){
   int good=0;for(int h=0;h<24;h++)if(ff[h]==ff[mt[h][d]])good|=1<<h;if(__builtin_popcount(good)<12)continue;
   function<bool(int)> rec=[&](int used){if(used==full)return true;int h=__builtin_ctz(full^used);if((good>>h&1)&&!(used>>mt[h][d]&1)&&rec(used|(1<<h)|(1<<mt[h][d])))return true;int hprev=mt[h][it[d]];if((good>>hprev&1)&&!(used>>hprev&1)&&rec(used|(1<<h)|(1<<hprev)))return true;return false;};
   if(rec(0)){cerr<<"unexpected 2-split\n";return 1;}
  }
 }
 for(auto &sp:split4){auto P=sp.P;auto T=sp.T;int a=T[0],b=-1;for(int h:T)if(mod(H[a][0]*H[h][1]-H[a][1]*H[h][0])){b=h;break;}assert(b>=0);int det=inv[mod(H[a][0]*H[b][1]-H[a][1]*H[b][0])];bool ok=true;for(int d:P)if(d){int x=mod(f[mt[a][d]]-f[a]),y=mod(f[mt[b][d]]-f[b]);int u=mod(det*(H[b][1]*x-H[a][1]*y)),v=mod(det*(-H[b][0]*x+H[a][0]*y));for(int t:T)if(mod(f[mt[t][d]]-f[t]-H[t][0]*u-H[t][1]*v)){ok=false;break;}if(!ok)break;}if(ok){cerr<<"unexpected 4-split\n";return 1;}}
 return 0;
}
int main(int argc,char**argv){init();init_split4();set<int> seen;vector<vector<int>> reps;for(int a=1;a<24;a++)for(int b=a+1;b<24;b++)for(int c=b+1;c<24;c++)for(int d=c+1;d<24;d++){int mask=1|(1<<a)|(1<<b)|(1<<c)|(1<<d);if(seen.count(mask))continue;vector<int>K={0,a,b,c,d};reps.push_back(K);for(int l=0;l<24;l++)for(int r=0;r<24;r++){int m=0;for(int k:K)m|=1<<mt[mt[l][k]][r];seen.insert(m);}}
 cerr<<"reps="<<reps.size()<<"\n";int start=argc>1?atoi(argv[1]):0, stop=argc>2?atoi(argv[2]):reps.size();for(int i=start;i<stop;i++){auto K=reps[i];vector<V>trans,right;long long prev=solutions;if(solve({},K,trans,right))return 1;cerr<<"rep="<<i<<" solutions="<<solutions-prev<<" unique_f="<<unique_f.size()<<" nodes="<<nodes<<"\n";}cerr<<"END tested="<<tested<<" viable="<<viable<<" solutions="<<solutions<<" nodes="<<nodes<<" dims:";for(int i=0;i<33;i++)if(dims[i])cerr<<" "<<i<<":"<<dims[i];cerr<<endl;if(start==0&&stop==(int)reps.size()){assert(solutions==34&&unique_f.size()==30);cout<<"PASS uniform: 172 K orbits, 34 projective row solutions, 30 functions, no final 2 or 4 split\n";}}
