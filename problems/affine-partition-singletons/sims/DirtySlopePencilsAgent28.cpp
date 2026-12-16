// Exact reciprocal slope and intercept pencil certificate, F17.
#include <bits/stdc++.h>
using namespace std;using W=uint64_t;using V=vector<int>;using U=uint32_t;
int m(int x){x%=17;return x<0?x+17:x;}int pw[17][10],iv[17];
void init(){for(int a=0;a<17;a++){pw[a][0]=1;for(int e=1;e<10;e++)pw[a][e]=m(a*pw[a][e-1]);for(int b=1;b<17;b++)if(m(a*b)==1)iv[a]=b;}}
vector<V> nullspace(vector<V>M,int n){int r=0;V piv;for(int j=0;j<n;j++){int i=r;while(i<(int)M.size()&&!M[i][j])i++;if(i==(int)M.size())continue;swap(M[i],M[r]);int u=iv[M[r][j]];for(int&v:M[r])v=m(v*u);for(i=0;i<(int)M.size();i++)if(i!=r){u=M[i][j];for(int k=j;k<n;k++)M[i][k]=m(M[i][k]-u*M[r][k]);}piv.push_back(j);r++;}vector<V>out;for(int j=0;j<n;j++)if(find(piv.begin(),piv.end(),j)==piv.end()){V v(n);v[j]=1;for(int i=0;i<r;i++)v[piv[i]]=m(-M[i][j]);out.push_back(v);}return out;}
map<V,V> moments(int d,int k){map<V,V>R;V v(k),B;auto rec=[&](auto&&self,int left,int a)->void{if(!left){assert(!R.count(v));R[v]=B;return;}for(int x=a;x<17;x++){B.push_back(x);for(int e=1;e<=k;e++)v[e-1]=m(v[e-1]+pw[x][e]);self(self,left-1,x);for(int e=1;e<=k;e++)v[e-1]=m(v[e-1]-pw[x][e]);B.pop_back();}};rec(rec,d,0);return R;}
struct Case{int r,s;V A,B,C;};
vector<Case> leading(){
 vector<Case>out;
 for(int r:{6})for(int s:{6,7})for(int n=s;n<=r+s-4;n++){
  int dA=n-s,dB=n-r;auto pa=moments(dA,r-1),pb=moments(dB,s-1);V a(r-1),b(s-1),S;W tested=0,hit=0;map<V,int> hist;
  auto dfs=[&](auto&&self,int left,int lo)->void{if(!left){tested++;if(!pa.count(a)||!pb.count(b))return;hit++;V v=S;for(int z=2;z<17;z++){auto w=S;for(int&x:w)x=m(x*z);sort(w.begin(),w.end());v=min(v,w);}hist[v]++;return;}
   for(int x=lo;x<17;x++){int y=iv[x];for(int e=1;e<r;e++)a[e-1]=m(a[e-1]+pw[x][e]);for(int e=1;e<s;e++)b[e-1]=m(b[e-1]+pw[y][e]);S.push_back(x);self(self,left-1,x);S.pop_back();for(int e=1;e<r;e++)a[e-1]=m(a[e-1]-pw[x][e]);for(int e=1;e<s;e++)b[e-1]=m(b[e-1]-pw[y][e]);}
  };dfs(dfs,n,1);
  cout<<r<<" "<<s<<" "<<n<<" tested "<<tested<<" hits "<<hit<<" orbits "<<hist.size()<<endl;
  for(auto&[v,c]:hist){V ap(r-1),bp(s-1);for(int x:v){for(int e=1;e<r;e++)ap[e-1]=m(ap[e-1]+pw[x][e]);for(int e=1;e<s;e++)bp[e-1]=m(bp[e-1]+pw[iv[x]][e]);}out.push_back({r,s,v,pa.at(ap),pb.at(bp)});for(int x:v)cout<<x<<" ";cout<<" : "<<c<<endl;}
 }return out;
}
int main(){init();auto cases=leading();
 vector<V> expected={{1,1,1,4,13,16,16,16},{1,1,2,2,5,6,11,14},{1,2,4,8,9,13,15,16},{1,2,4,8,9,13,15,16},{1,1,2,4,8,9,13,15,16},{1,2,3,4,8,9,13,15,16}};
 assert(cases.size()==expected.size());for(int j=0;j<(int)cases.size();j++)assert(cases[j].A==expected[j]);
 for(int ci=0;ci<(int)cases.size();ci++){
  auto [r,s,A,B,C]=cases[ci];int n=A.size(),dA=n-s,dB=n-r,N=n+dA+dB;V IA=A;for(int&a:IA)a=iv[a];vector<V>M;
  for(int k=1;k<=r-2;k++){V v(N);for(int i=0;i<n;i++)v[i]=pw[A[i]][k];for(int i=0;i<dA;i++)v[n+i]=m(-pw[B[i]][k]);M.push_back(v);}
  for(int k=1;k<=s-2;k++){V v(N);for(int i=0;i<n;i++)v[i]=m(-pw[IA[i]][k+1]);for(int i=0;i<dB;i++)v[n+dA+i]=m(-pw[C[i]][k]);M.push_back(v);}
  for(int j:{0,int(find_if(A.begin(),A.end(),[&](int a){return a!=A[0];})-A.begin())}){V v(N);v[j]=1;M.push_back(v);}
  auto K=nullspace(M,N);V c(N);W tested=0,distinct=0,moment=0,hit=0,configs=0;set<pair<U,U>> pairsets;
  auto checkpencil=[&](const V&ic){
   assert(ci>=2);int skip=-1;
   if(n==9){int jA=-1,jB=-1;for(int j=0;j<dA;j++)if(B[j]){assert(jA<0);jA=j;}for(int j=0;j<dB;j++)if(C[j]){assert(jB<0);jB=j;}assert(jA>=0&&jB>=0);
    for(int j=0;j<n;j++)if(A[j]==B[jA]&&c[j]==c[n+jA]&&IA[j]==C[jB]&&ic[j]==c[n+dA+jB]){assert(skip<0);skip=j;}assert(skip>=0);
   }else{for(int v:B)assert(!v);for(int v:C)assert(!v);}
   V a;for(int j=0;j<n;j++)if(j!=skip)a.push_back(A[j]);assert(a.size()==8);sort(a.begin(),a.end());assert(a==V({1,2,4,8,9,13,15,16}));
   bool concurrent=false;for(int x=0;x<17;x++){set<int>y;for(int j=0;j<n;j++)if(j!=skip)y.insert(m(A[j]*x+c[j]));concurrent|=y.size()==1;}assert(concurrent);
  };
  auto test=[&](){tested++;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(A[i]==A[j]&&c[i]==c[j])return;distinct++;V ic(n);for(int i=0;i<n;i++)ic[i]=m(-c[i]*IA[i]);
   for(int l=2;l<=max(r,s)-2;l++){for(int k=1;k+l<r;k++){int v=0;for(int i=0;i<n;i++)v+=pw[A[i]][k]*pw[c[i]][l];for(int i=0;i<dA;i++)v-=pw[B[i]][k]*pw[c[n+i]][l];if(m(v))return;}for(int k=1;k+l<s;k++){int v=0;for(int i=0;i<n;i++)v+=pw[IA[i]][k]*pw[ic[i]][l];for(int i=0;i<dB;i++)v-=pw[C[i]][k]*pw[c[n+dA+i]][l];if(m(v))return;}}
   moment++;U bs[17]{},as[17]{};
   auto residual=[&](int t,const V&a,const V&b,const V&alpha,int off){int cnt[17]{};for(int i=0;i<n;i++)cnt[m(a[i]*t+b[i])]++;for(int i=0;i<(int)alpha.size();i++)cnt[m(alpha[i]*t+c[off+i])]--;U z=0;for(int y=0;y<17;y++){if(cnt[y]<0||cnt[y]>1)return U(0);if(cnt[y])z|=1u<<y;}return z;};
   for(int x=0;x<17;x++)bs[x]=residual(x,A,c,B,n);for(int y=0;y<17;y++)as[y]=residual(y,IA,ic,C,n+dA);
   set<U>AB,BA;for(auto a:as)if(a)AB.insert(a);for(auto b:bs)if(b)BA.insert(b);bool ok=false;
   for(U a:AB)for(U b:BA){bool pass=true;for(int x=0;x<17;x++)if(a>>x&1)pass&=bs[x]==b;for(int y=0;y<17;y++)if(b>>y&1)pass&=as[y]==a;
    if(pass){ok=true;configs++;pairsets.insert({a,b});}
   }if(ok){hit++;checkpencil(ic);}
  };
  auto dfs=[&](auto&&self,int k)->void{if(k==(int)K.size()){test();return;}for(int a=0;a<17;a++){self(self,k+1);for(int i=0;i<N;i++)c[i]=m(c[i]+K[k][i]);}};dfs(dfs,0);
  cout<<"CASE "<<ci<<" dim "<<K.size()<<" tested "<<tested<<" distinct "<<distinct<<" moments "<<moment<<" intercept hits "<<hit<<" configurations "<<configs<<" low pairs "<<pairsets.size()<<endl;
  assert(hit==V({0,0,6272,896,28672,15232})[ci]);
 }
}
