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
 void check(const vector<int>&as){leaves++;vector<U>A(n);int E=0,T=0,S=0,Q=0;int en[22][22];memset(en,-1,sizeof(en));for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(st[i][j]==1||(st[i][j]==-2&&as[id[i][j]]==1)){add(A,i,j);en[i][j]=en[j][i]=E++;}for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(A[i]>>j&1){int t=pc(A[i]&A[j]);if(t<2||t>4)return;T+=t;S+=t==3;Q+=t==4;}T/=3;if(n-E+T!=1||S!=6||Q!=1)return;cores++;vector<array<int,3>>tr;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(A[i]>>j&1)for(int k=j+1;k<n;k++)if((A[i]&A[j])>>k&1)tr.push_back({en[i][j],en[i][k],en[j][k]});if(rank(tr,E,2)!=T)return;f2zero++;if(rank(tr,E,3)!=T)return;f3zero++;cout<<"WITNESS S="<<S<<" n="<<n<<" E="<<E<<" T="<<T<<endl;for(U x:A)cout<<x<<" ";cout<<endl;}
 void dfs(vector<int>a){nodes++;if(!propagate(a))return;int v=0,best=-1;vector<int>freq(vars+1);for(auto&C:clauses){bool sat=0;for(int l:C)if(a[abs(l)]&&(a[abs(l)]==1)==(l>0)){sat=1;break;}if(!sat)for(int l:C)if(!a[abs(l)])freq[abs(l)]++;}for(int i=1;i<=vars;i++)if(!a[i]&&freq[i]>best){best=freq[i];v=i;}if(!v){check(a);return;}a[v]=1;dfs(a);a[v]=-1;dfs(a);}
};

struct P{U m;int u,v;};
vector<U>A0;vector<P>pat;vector<int>byu[8];vector<int>sel;int vu[7],vv[6],adeg[14];long long patterns,compatible,solvernodes,leaves,cores,f2zero,both;
int pair_rule(U x,U y){U c=x&y;bool force=false,forbid=false;for(U t=c;t;t&=t-1){U q=t&(t-1);if(A0[ix(t)]&q)forbid=true;if(q&~A0[ix(t)])force=true;}if(pc(c)>2)force=true;for(U t=x&~y;t;t&=t-1)if(A0[ix(t)]&(y&~x))forbid=true;if(force&&forbid)return 2;if(force)return 1;if(forbid)return -1;return 0;}
bool addpat(int p){auto m=pat[p].m;for(U t=m;t;t&=t-1)if(adeg[ix(t)]>=7)return false;for(int q:sel)if(pair_rule(m,pat[q].m)==2)return false;for(U t=m;t;t&=t-1)adeg[ix(t)]++;sel.push_back(p);if(pat[p].v>=0)vv[pat[p].v]++;return true;}
void poppat(){int p=sel.back();sel.pop_back();for(U t=pat[p].m;t;t&=t-1)adeg[ix(t)]--;if(pat[p].v>=0)vv[pat[p].v]--;}
void solve(){patterns++;if(any_of(vv,vv+6,[](int n){return n<1||n>2;}))return;for(int i=2;i<14;i++)if(adeg[i]<5||adeg[i]>7)return;int n7=count(adeg+2,adeg+14,7);if(n7>6)return;
 Solver s;for(int i=0;i<14;i++)for(int j=i+1;j<14;j++)if(A0[i]>>j&1)s.set(i,j,1);for(int i=0;i<8;i++)for(U t=pat[sel[i]].m;t;t&=t-1)s.set(14+i,ix(t),1);
 int fixed[8]={},poss[8]={};for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){int r=pair_rule(pat[sel[i]].m,pat[sel[j]].m);if(r==2)return;if(r==1){s.set(14+i,14+j,1);fixed[i]++;fixed[j]++;}if(r==0){s.optional(14+i,14+j);poss[i]++;poss[j]++;}}
 for(int i=0;i<8;i++){int b=pc(pat[sel[i]].m);if(b+fixed[i]>7||b+fixed[i]+poss[i]<5)return;}
 compatible++;s.init();s.dfs(s.assign);solvernodes+=s.nodes;leaves+=s.leaves;cores+=s.cores;f2zero+=s.f2zero;both+=s.f3zero;
}
void rec(int i){if(i==7){for(int p=0;p<(int)pat.size();p++)if(addpat(p)){solve();poppat();}return;}for(int p:byu[i+1])if(addpat(p)){rec(i+1);poppat();}}
int main(){for(auto matching:vector<vector<pair<int,int>>>{{{0,1},{2,3}},{{0,2},{1,3}},{{0,3},{1,2}}}){A0.assign(14,0);add(A0,0,1);vector<pair<int,int>>E,F;for(int i=0;i<4;i++){add(A0,0,2+i);add(A0,1,2+i);add(A0,0,6+i);add(A0,1,10+i);add(A0,2+i,6+i);add(A0,2+i,10+i);E.emplace_back(2+i,6+i);F.emplace_back(2+i,10+i);}for(int i=0;i<3;i++){add(A0,6+i,7+i);E.emplace_back(6+i,7+i);}for(auto[i,j]:matching){add(A0,10+i,10+j);F.emplace_back(10+i,10+j);}pat.clear();for(auto&v:byu)v.clear();
 for(U m=0;m<(1u<<12);m++){U S=m<<2;bool ok=true;for(int i=0;i<14;i++){U c=A0[i]&S;if(S>>i&1){for(U t=c;t;t&=t-1)if(A0[ix(t)]&c)ok=false;}else if(pc(c)>2||(pc(c)==2&&!(A0[ix(c)]&c)))ok=false;}if(!ok)continue;int e=-1,f=-1;for(int i=0;i<7;i++)if((S>>E[i].first&1)&&(S>>E[i].second&1))e=i;for(int i=0;i<6;i++)if((S>>F[i].first&1)&&(S>>F[i].second&1))f=i;byu[e+1].push_back(pat.size());pat.push_back({S,e,f});}
 for(int i=0;i<14;i++)adeg[i]=pc(A0[i]);memset(vv,0,sizeof(vv));patterns=compatible=solvernodes=leaves=cores=f2zero=both=0;rec(0);cout<<"matching="<<matching[0].first<<","<<matching[0].second<<" patterns="<<pat.size()<<" assignments="<<patterns<<" compatible="<<compatible<<" nodes="<<solvernodes<<" leaves="<<leaves<<" cores="<<cores<<" f2zero="<<f2zero<<" both="<<both<<endl;
}}
