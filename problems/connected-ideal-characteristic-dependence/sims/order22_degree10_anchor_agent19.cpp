#include<bits/stdc++.h>
using namespace std;using U=uint32_t;using L=uint64_t;
int pc(U x){return __builtin_popcount(x);}int ix(U x){return __builtin_ctz(x);}void add(vector<U>&A,int i,int j){A[i]|=1u<<j;A[j]|=1u<<i;}
struct Solver{
 int n=22,vars=0;int st[22][22]; // -2 unknown variable, -1 absent, +1 present; variable ids in id
 int id[22][22];vector<pair<int,int>>opts;vector<vector<int>>clauses;vector<int>assign;long long nodes=0,leaves=0,cores=0,f2zero=0,f3zero=0;int maxT=0;
 Solver(){memset(st,0,sizeof(st));memset(id,0,sizeof(id));for(int i=0;i<n;i++)for(int j=0;j<n;j++)st[i][j]=-1;}
 void set(int i,int j,int x){st[i][j]=st[j][i]=x;}
 void optional(int i,int j){set(i,j,-2);id[i][j]=id[j][i]=++vars;opts.emplace_back(i,j);}
 // Clause forbids a conjunction of edge values, e.g. induced square or K4.
 void forbid(vector<tuple<int,int,int>>conj){vector<int>C;for(auto[i,j,val]:conj){if(st[i][j]==-2)C.push_back(val==1?-id[i][j]:id[i][j]);else if(st[i][j]!=val)return;}clauses.push_back(move(C));}
 void init(){
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++){
   vector<tuple<int,int,int>>K={{a,b,1},{a,c,1},{a,d,1},{b,c,1},{b,d,1},{c,d,1}};forbid(K);
   for(int k=0;k<3;k++){auto C=K;int p=k==0?0:k==1?1:2,q=k==0?5:k==1?4:3;get<2>(C[p])=-1;get<2>(C[q])=-1;forbid(C);}
  }
  assign.assign(vars+1,0);
 }
 bool propagate(vector<int>&a){bool change=true;while(change){change=false;for(auto&C:clauses){int un=0,last=0;bool sat=false;for(int l:C){int x=a[abs(l)];if(x==0){un++;last=l;}else if((x==1)==(l>0)){sat=true;break;}}if(sat)continue;if(!un)return false;if(un==1){a[abs(last)]=last>0?1:-1;change=true;}}}return true;}
 int rank(vector<array<int,3>>&tris,int E,int p){vector<vector<int>>basis(E);int r=0;for(auto t:tris){vector<int>v(E);v[t[0]]=1;v[t[1]]=p-1;v[t[2]]=1;for(int j=E-1;j>=0;j--)if(v[j]){if(basis[j].empty()){int z=v[j]==1?1:p-1;for(int&x:v)x=x*z%p;basis[j]=v;r++;break;}int a=v[j];for(int k=0;k<=j;k++)v[k]=(v[k]-a*basis[j][k]+p*p)%p;}}return r;}
 void check(const vector<int>&as){leaves++;vector<U>A(n);int E=0,T=0,S=0;int en[22][22];memset(en,-1,sizeof(en));for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(st[i][j]==1||(st[i][j]==-2&&as[id[i][j]]==1)){add(A,i,j);en[i][j]=en[j][i]=E++;}for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(A[i]>>j&1){int t=pc(A[i]&A[j]);if(t<2||t>4)return;T+=t;S+=t==3;}T/=3;if(n-E+T>1)return;cores++;vector<array<int,3>>tr;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(A[i]>>j&1)for(int k=j+1;k<n;k++)if((A[i]&A[j])>>k&1)tr.push_back({en[i][j],en[i][k],en[j][k]});if(rank(tr,E,2)!=T)return;f2zero++;if(rank(tr,E,3)!=T)return;f3zero++;cout<<"WITNESS S="<<S<<" n="<<n<<" E="<<E<<" T="<<T<<endl;for(U x:A)cout<<x<<" ";cout<<endl;}
 void dfs(vector<int>a){nodes++;if(!propagate(a))return;int v=0,best=-1;vector<int>freq(vars+1);for(auto&C:clauses){bool sat=0;for(int l:C)if(a[abs(l)]&&(a[abs(l)]==1)==(l>0)){sat=1;break;}if(!sat)for(int l:C)if(!a[abs(l)])freq[abs(l)]++;}for(int i=1;i<=vars;i++)if(!a[i]&&freq[i]>best){best=freq[i];v=i;}if(!v){check(a);return;}a[v]=1;dfs(a);a[v]=-1;dfs(a);}
};

struct Counts{long long nodes=0,leaves=0,cores=0,f2zero=0,both=0;int vars=0,patterns=0;};
Counts runlink(const vector<pair<int,int>>&Ledges,const string&name){
 vector<U>L(11);vector<vector<int>>inc(11);
 for(int e=0;e<11;e++){auto[u,v]=Ledges[e];add(L,u,v);inc[u].push_back(e);inc[v].push_back(e);}
 vector<vector<vector<pair<int,int>>>> patterns(11);
 for(int u=1;u<=10;u++){
  vector<pair<int,int>>ps;for(int e:inc[u])for(int f:inc[u])if(e<f)ps.emplace_back(e,f);
  for(int m=0;m<(1<<(int)ps.size());m++){
   vector<int>d(11);vector<pair<int,int>>es;for(int j=0;j<(int)ps.size();j++)if(m>>j&1){auto[e,f]=ps[j];d[e]++;d[f]++;es.push_back({e,f});}
   bool ok=true;for(int e:inc[u])if(!d[e])ok=false;
   // Forest only, since any triangle in group is K4 and any cycle of length 4 is C4.
   if(ok&&es.size()<inc[u].size())patterns[u].push_back(es);
  }
 }
 Counts tot;vector<vector<pair<int,int>>>take(11);
 function<void(int)>rec=[&](int u){if(u<=10){for(auto&p:patterns[u]){take[u]=p;rec(u+1);}return;}
  Solver s;for(int i=1;i<=10;i++)s.set(0,i,1);
  for(int e=0;e<11;e++){auto[u,v]=Ledges[e];s.set(u,v,1);s.set(u,11+e,1);s.set(v,11+e,1);}
  for(int u=1;u<=10;u++)for(auto[e,f]:take[u])s.set(11+e,11+f,1);
  for(int e=0;e<11;e++)for(int f=e+1;f<11;f++){
   auto[u,v]=Ledges[e];auto[x,y]=Ledges[f];U P=(1u<<u)|(1u<<v),Q=(1u<<x)|(1u<<y);
   if(P&Q)continue;if((L[u]|L[v])&Q)continue;s.optional(11+e,11+f);
  }
  s.init();s.dfs(s.assign);tot.patterns++;tot.vars=max(tot.vars,s.vars);tot.nodes+=s.nodes;tot.leaves+=s.leaves;tot.cores+=s.cores;tot.f2zero+=s.f2zero;tot.both+=s.f3zero;
 };
 rec(1);cout<<name<<" patterns="<<tot.patterns<<" vars="<<tot.vars<<" nodes="<<tot.nodes<<" leaves="<<tot.leaves<<" cores="<<tot.cores<<" f2zero="<<tot.f2zero<<" both="<<tot.both<<endl;return tot;
}
int main(){
 vector<pair<int,int>>D;for(int i=1;i<=5;i++)D.emplace_back(i,i==5?1:i+1);for(int i=6;i<=10;i++)D.emplace_back(i,i==10?6:i+1);D.emplace_back(1,6);runlink(D,"dumbbell");
 for(int a=1;a<=11;a++)for(int b=a;b<=11;b++){int c=11-a-b;if(c<b||a+b<5)continue;vector<pair<int,int>>es;int next=3;for(int l:{a,b,c}){int p=1;for(int j=1;j<l;j++){es.emplace_back(p,next);p=next++;}es.emplace_back(p,2);}assert(next==11);runlink(es,"theta "+to_string(a)+","+to_string(b)+","+to_string(c));}
 vector<pair<int,int>>F;int next=2;for(int l:{5,6}){int p=1;for(int j=1;j<l;j++){F.emplace_back(p,next);p=next++;}F.emplace_back(p,1);}assert(next==11);runlink(F,"figure8 5,6");
}
