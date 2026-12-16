#include <bits/stdc++.h>
using namespace std;
using Sig=tuple<int,int,int>;
int N;vector<pair<int,int>> pairs;
map<pair<int,int>,vector<Sig>> cache;
int p3(int x){while(x<0)x+=3;return x%3;}
struct DSU{int p[7];DSU(){iota(p,p+7,0);}int f(int x){return p[x]==x?x:p[x]=f(p[x]);}bool u(int x,int y){x=f(x);y=f(y);if(x==y)return false;p[x]=y;return true;}};
Sig signmat(int A[7][7]){
 int lab[7],c=1;
 for(int i=0;i<N;i++){int first=0,mask=0;for(int j=0;j<N;j++)if(A[i][j]){first=A[i][j];break;}if(!first)return {-1,0,0};for(int j=0;j<N;j++)mask=mask*3+(A[i][j]*first)%3;lab[i]=mask;}
 for(int i=0;i<N;i++){int m=0;for(int j=0;j<N;j++)m+=(lab[i]==lab[j]);c=max(c,m);}int a=0,cap=1;while(cap<c)cap*=3,a++;
 int W[7][7];memcpy(W,A,sizeof W);int r=0,det=1;
 for(int i=0;i<N;i++){
  int k=i;while(k<N&&!W[k][k])k++;
  if(k==N){int x=-1,y=-1;for(int u=i;u<N&&x<0;u++)for(int v=u+1;v<N;v++)if(W[u][v]){x=u;y=v;break;}if(x<0)break;
   for(int j=0;j<N;j++)W[x][j]=(W[x][j]+W[y][j])%3;
   for(int j=0;j<N;j++)W[j][x]=(W[j][x]+W[j][y])%3;k=x;
  }
  if(k!=i){for(int j=0;j<N;j++)swap(W[k][j],W[i][j]);for(int j=0;j<N;j++)swap(W[j][k],W[j][i]);}
  int d=W[i][i];if(!d)abort();r++;det=det*d%3;
  for(int j=i+1;j<N;j++)for(int k=j;k<N;k++)W[j][k]=W[k][j]=p3(W[j][k]-W[j][i]*d*W[i][k]);
 }
 return {r,a,det};
}
vector<Sig> get(int m,int b){
 auto key=make_pair(m,b);if(cache.count(key))return cache[key];
 DSU d;vector<pair<int,int>> rest;int A[7][7]={};for(int i=0;i<N;i++)A[i][i]=b;
 for(int k=0;k<(int)pairs.size();k++)if(m>>k&1){auto [i,j]=pairs[k];A[i][j]=A[j][i]=1;if(!d.u(i,j))rest.push_back({i,j});}
 if(!b)for(int i=0;i<N;i++){bool nonzero=false;for(int j=0;j<N;j++)nonzero|=A[i][j]!=0;if(!nonzero)return cache[key]={};}
 set<Sig>S;for(int a=0;a<(1<<(int)rest.size());a++){for(int k=0;k<(int)rest.size();k++){auto[i,j]=rest[k];A[i][j]=A[j][i]=1+((a>>k)&1);}S.insert(signmat(A));}
 return cache[key]=vector<Sig>(S.begin(),S.end());
}
int minD(const vector<Sig>& S,int f){int D=999;for(auto [r,a,d]:S)D=min(D,r+2*max(a,f));return D;}
int types(const vector<Sig>& S,int f,int D){int t=0;for(auto [r,a,d]:S){int k=max(a,f);int dd=r+2*k;if(dd<D)return 3;if(dd==D)t|=1<<((d==2)^(k%2));}return t;}
bool cert(int m,int b){
 auto S=get(m,b);if(S.empty())return false;
 int maxF=0,c=1;while(c<N)c*=3,maxF++;
 vector<int>D;for(int f=0;f<=maxF;f++)D.push_back(minD(S,f)-1);
 vector<int>E(maxF+1),Z(maxF+1);
 for(int k=0;k<(int)pairs.size();k++)if(m>>k&1){auto Q=get(m^(1<<k),b);for(int f=0;f<=maxF;f++)E[f]|=types(Q,f,D[f]);if(all_of(E.begin(),E.end(),[](int t){return t==3;}))break;}
 if(any_of(E.begin(),E.end(),[](int t){return !t;}))return false;
 for(int k=0;k<(int)pairs.size();k++)if(!(m>>k&1)){auto Q=get(m^(1<<k),b);for(int f=0;f<=maxF;f++)Z[f]|=types(Q,f,D[f]);bool ok=true;for(int f=0;f<=maxF;f++)if(!(E[f]&Z[f]))ok=false;if(ok)return true;}
 return false;
}
int main(){int n,m,ok;map<int,array<int,4>>counts;while(cin>>n>>m>>ok){if(N!=n){N=n;pairs.clear();cache.clear();for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)pairs.push_back({i,j});}
 auto& a=counts[n];a[0]++;if(ok){a[1]++;cout<<n<<" "<<m<<" B\n";continue;}int b=cert(m,0)?0:cert(m,1)?1:-1;if(b>=0){a[2+b]++;cout<<n<<" "<<m<<" T"<<b<<"\n";}else cout<<n<<" "<<m<<" X\n";}
 for(auto [n,a]:counts)cerr<<n<<" "<<a[0]<<" "<<a[1]<<" "<<a[2]<<" "<<a[3]<<"\n";
}
