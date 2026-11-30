#include <bits/stdc++.h>
using namespace std;
constexpr int K=8,V=18,P=10007;
int invs[P],k,s,m,n,D[K],M[K][K],cap[K],attach[V],deg[V],H[V][V];
vector<pair<int,int>> match;vector<vector<uint8_t>> feas;vector<int> signmask,pow5;
uint64_t skeleton_count,ambig_count,quotient_count,nonzero_count;bool found=false,bip=false;
int mod(int a){a%=P;return a<0?a+P:a;}
struct DSU{int p[V];DSU(){iota(p,p+V,0);}int f(int x){return p[x]==x?x:p[x]=f(p[x]);}bool u(int x,int y){x=f(x);y=f(y);if(x==y)return false;p[x]=y;return true;}};
bool prepare(){
 match.clear();vector<int> cotree;DSU d;
 for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(M[i][j]==1){if(!d.u(i,j))cotree.push_back(match.size());match.push_back({i,j});}
 if(cotree.empty())return false;feas.clear();signmask.clear();int S[K][K];
 for(int bits=0;bits<(1<<cotree.size());bits++){
  int neg=0;for(int j=0;j<(int)cotree.size();j++)if(bits>>j&1)neg|=1<<cotree[j];
  memset(S,0,sizeof(S));for(int i=0;i<k;i++)S[i][i]=2-M[i][i];for(int e=0;e<(int)match.size();e++){auto[i,j]=match[e];S[i][j]=S[j][i]=(neg>>e&1)?-1:1;}
  vector<uint8_t> good(pow5[k],0);int t[K];
  function<void(int,int)> add=[&](int i,int code){if(i==k){good[code]=1;return;}for(int x=-2+abs(t[i]);x<=2-abs(t[i]);x+=2)add(i+1,code+(x+2)*pow5[i]);};
  function<void(int)> ts=[&](int i){if(i==k){for(int j=0;j<k;j++){int z=0;for(int l=0;l<k;l++)z+=S[j][l]*t[l];if(z)return;}add(0,0);return;}for(int x=-2;x<=2;x++){t[i]=x;ts(i+1);}};ts(0);
  feas.push_back(move(good));signmask.push_back(neg);
 }
 for(int i=1;i<(int)feas.size();i++)if(feas[i]!=feas[0])return true;return false;
}
void printsol(vector<int> const&values,vector<int> const&witness){
 cout<<"FOUND n="<<n<<" k="<<k<<" s="<<s<<"\nM:"<<endl;for(int i=0;i<k;i++){for(int j=0;j<k;j++)cout<<M[i][j]<<" ";cout<<"\n";}cout<<"attach:";for(int i=0;i<s;i++)cout<<" "<<attach[i];cout<<"\nH:";for(int i=0;i<s;i++)for(int j=i+1;j<s;j++)if(H[i][j])cout<<" "<<i<<"-"<<j;cout<<"\n";
 for(int i=0;i<(int)values.size();i++){cout<<"positive="<<values[i]<<" crossed:";for(int j=0;j<(int)match.size();j++)if(signmask[i]>>j&1)cout<<" "<<match[j].first<<"-"<<match[j].second;cout<<"\n";}cout<<"positive aggregate:";for(int x:witness)cout<<" "<<x;cout<<endl;
}
void examine(){
 quotient_count++;DSU d;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(M[i][j])d.u(i,j);for(int i=0;i<s;i++){if(attach[i]>=0)d.u(attach[i],k+i);for(int j=i+1;j<s;j++)if(H[i][j])d.u(k+i,k+j);}for(int i=1;i<m;i++)if(d.f(i)!=d.f(0))return;
 vector<int> valid(feas.size(),1);if(s==0){bool mix=false;for(int i=0;i<k;i++){if(M[i][i]==2)mix=true;for(int j=i+1;j<k;j++)if(M[i][j]==2)mix=true;}if(!mix)for(int i=0;i<(int)valid.size();i++)if(!signmask[i])valid[i]=0;}
 if(count(valid.begin(),valid.end(),1)<2)return;
 if(bip){int color[V];fill(color,color+m,-1);color[0]=0;vector<int> todo={0};
 auto adj=[&](int a,int b){if(a<k&&b<k)return a!=b&&M[a][b]!=0;if(a>=k&&b>=k)return H[a-k][b-k]!=0;if(a>=k)swap(a,b);return attach[b-k]==a;};
 for(size_t i=0;i<todo.size();i++){int a=todo[i];for(int b=0;b<m;b++)if(adj(a,b)){if(color[b]==color[a])return;if(color[b]<0){color[b]=1-color[a];todo.push_back(b);}}}}
 int A[V][V]={};for(int i=0;i<k;i++)for(int j=0;j<k;j++)A[i][j]=M[i][j];for(int i=0;i<s;i++){if(attach[i]>=0){A[attach[i]][k+i]=2;A[k+i][attach[i]]=1;}A[k+i][k+i]=1;for(int j=0;j<s;j++)if(H[i][j])A[k+i][k+j]=1;}
 int rank=0,piv[V],isp[V]={};for(int j=0;j<m;j++){int p=rank;while(p<m&&!A[p][j])p++;if(p==m)continue;for(int l=j;l<m;l++)swap(A[p][l],A[rank][l]);int inv=invs[A[rank][j]];for(int l=j;l<m;l++)A[rank][l]=(A[rank][l]*inv)%P;for(int i=rank+1;i<m;i++)if(A[i][j]){int b=A[i][j];for(int l=j;l<m;l++)A[i][l]=mod(A[i][l]-b*A[rank][l]);}piv[rank++]=j;isp[j]=1;}
 if(rank==m)return;nonzero_count++;vector<int> free;for(int j=0;j<m;j++)if(!isp[j])free.push_back(j);int z[V]={};vector<int> pos(feas.size(),0),wit;int npos=0,validnum=count(valid.begin(),valid.end(),1);
 function<void(int)> rec=[&](int idx){if(npos==validnum)return;if(idx==(int)free.size()){
  for(int i=rank-1;i>=0;i--){int j=piv[i],t=0;for(int l=j+1;l<m;l++)t=mod(t+A[i][l]*z[l]);t=mod(-t);if(t>P/2)t-=P;if(abs(t)>(j<k?2:1))return;z[j]=t;}
  if(accumulate(z,z+m,0)<=0)return;int code=0;for(int i=0;i<k;i++)code+=(z[i]+2)*pow5[i];for(int i=0;i<(int)feas.size();i++)if(valid[i]&&!pos[i]&&feas[i][code]){pos[i]=1;npos++;wit.assign(z,z+m);}return;
 }int j=free[idx],b=j<k?2:1;for(int x=-b;x<=b;x++){z[j]=x;rec(idx+1);}};rec(0);
 if(npos>0&&npos<validnum){for(int i=0;i<(int)pos.size();i++)if(!valid[i])pos[i]=-1;printsol(pos,wit);found=true;}
}
void singleton_rows(int i){if(found)return;if(i==s){examine();return;}vector<int> can;for(int j=i+1;j<s;j++)if(deg[j]<(attach[j]>=0?1:3))can.push_back(j);int b=(attach[i]>=0?1:3)-deg[i];function<void(int,int)> rec=[&](int j,int left){if(found)return;if(j==(int)can.size()){if(deg[i]||attach[i]>=0||s==1)singleton_rows(i+1);return;}rec(j+1,left);if(left){int l=can[j];H[i][l]=H[l][i]=1;deg[i]++;deg[l]++;rec(j+1,left-1);deg[i]--;deg[l]--;H[i][l]=H[l][i]=0;}};rec(0,b);}
void attachments(int i,int used){if(found)return;if(i==k){if(!used&&s)return;for(int j=used;j<s;j++)attach[j]=-1;memset(H,0,sizeof(H));memset(deg,0,sizeof(deg));singleton_rows(0);return;}for(int a=0;a<=min(cap[i],s-used);a++){if(found)return;for(int j=used;j<used+a;j++)attach[j]=i;attachments(i+1,used+a);}}
uint64_t skeletoncode(const vector<int>&p){uint64_t x=0;for(int i=0;i<k;i++){x=x*2+M[p[i]][p[i]]-1;for(int j=i+1;j<k;j++)x=x*3+M[p[i]][p[j]];}return x;}
bool canonical(){vector<int> p(k);iota(p.begin(),p.end(),0);uint64_t x=skeletoncode(p);while(next_permutation(p.begin(),p.end()))if(skeletoncode(p)<x)return false;return true;}
void skeleton_rows(int i){if(found)return;if(i==k){skeleton_count++;if(!canonical())return;if(bip){int c[K];fill(c,c+k,-1);for(int a=0;a<k;a++)if(c[a]<0){c[a]=0;vector<int> todo={a};for(size_t i=0;i<todo.size();i++)for(int b=0;b<k;b++)if(b!=todo[i]&&M[todo[i]][b]){if(c[b]==c[todo[i]])return;if(c[b]<0){c[b]=1-c[todo[i]];todo.push_back(b);}}}}if(!prepare())return;ambig_count++;for(int j=0;j<k;j++)cap[j]=3-D[j];attachments(0,0);return;}for(int d=0;d<=(bip?0:1);d++){if(D[i]+d>3)continue;D[i]+=d;M[i][i]=1+d;function<void(int)> rec=[&](int j){if(found)return;if(j==k){if(D[i]||s)skeleton_rows(i+1);return;}for(int a=0;a<=min({2,3-D[i],3-D[j]});a++){M[i][j]=M[j][i]=a;D[i]+=a;D[j]+=a;rec(j+1);D[i]-=a;D[j]-=a;}};rec(i+1);D[i]-=d;}}
int main(int argc,char**argv){for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1){invs[i]=j;break;}pow5={1};for(int i=1;i<=K;i++)pow5.push_back(5*pow5.back());int lo=argc>1?atoi(argv[1]):10,hi=argc>2?atoi(argv[2]):12,km=argc>3?atoi(argv[3]):6;bip=argc>4&&string(argv[4])=="bipartite";
 for(n=lo;n<=hi;n++)for(k=3;k<=min(km,n/2);k++){s=n-2*k;m=k+s;skeleton_count=ambig_count=quotient_count=nonzero_count=0;memset(D,0,sizeof(D));memset(M,0,sizeof(M));skeleton_rows(0);cerr<<"n="<<n<<" k="<<k<<" skel="<<skeleton_count<<" diff="<<ambig_count<<" q="<<quotient_count<<" sing="<<nonzero_count<<"\n";if(found)return 0;}}
