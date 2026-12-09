#include <bits/stdc++.h>
using namespace std; using H=array<int,7>; constexpr int a=10,m=7;
H e,mask;vector<H> perms;vector<int> options[m][m];map<int,int> counts;int C2(int x){return x*(x-1)/2;}
int pop(int x){return __builtin_popcount((unsigned)x);}int pairmask(int s){int b=0,k=0;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++,k++)if((s>>i&1)&&(s>>j&1))b|=1<<k;return b;}
int trans(int s,const H&p){int t=0;for(int i=0;i<m;i++)if(s>>i&1)t|=1<<p[i];return t;}
bool canonical(){for(auto&p:perms){H q{};for(int i=0;i<m;i++)q[p[i]]=trans(mask[i],p);if(q<mask)return false;}return true;}
void rec(int j,int used,int M){if(j==m){if(canonical()){counts[223-M]++;for(int x:mask)cout<<x<<' ';cout<<223-M<<'\n';}return;}for(int s:options[j][e[j]]){int b=pairmask(s);if(!(b&used)){mask[j]=s;rec(j+1,b|used,M);}}}
void prof(int j,int Q,int M){if(Q>21)return;if(j==m){int S=223-M;if(S!=10&&S!=11&&S!=19&&S!=27)return;perms.clear();H p;iota(p.begin(),p.end(),0);do{bool ok=true;for(int i=0;i<m;i++)if(e[p[i]]!=e[i])ok=false;if(ok)perms.push_back(p);}while(next_permutation(p.begin()+1,p.end()));rec(0,0,M);return;}for(e[j]=(j<=1?0:e[j-1]);e[j]<m;e[j]++)prof(j+1,Q+C2(e[j]+1),M+C2(a-e[j]));}
int main(){for(int s=1;s<1<<m;s++)for(int i=0;i<m;i++)if(s>>i&1)options[i][pop(s)-1].push_back(s);prof(0,0,0);for(auto [s,c]:counts)cerr<<s<<' '<<c<<'\n';}
