#include <bits/stdc++.h>
using namespace std;
constexpr int Q=17,NP=289; int inv[17];int md(int x){x%=17;return x<0?x+17:x;}
int root(int a,int b){int da=md(a/17-b/17), db=md(a%17-b%17);return da?md(-db*inv[da]):17;}
int code(vector<int> r){sort(r.begin(),r.end());int c=0;for(int x:r)c=c*18+x;return c;}
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
 string s;vector<vector<vector<int>>> P(10);vector<int> masks(10);int i,A,m,n;string r;while(cin>>i>>A>>m>>r>>n){masks[i]=A;vector<int> v;for(char c:r)v.push_back(c-'a');P[i].push_back(v);while(n--)cin>>s;}
 static int roots[NP][NP];for(int i=0;i<NP;i++)for(int j=0;j<NP;j++)if(i!=j)roots[i][j]=root(i,j);
 long long total=0;for(int id=0;id<10;id++){if(argc>1&&stoi(argv[1])!=id)continue;vector<vector<unsigned char>> ok(6);int p=1;for(int k=0;k<=5;k++){ok[k].assign(p,0);p*=18;}for(auto r:P[id])for(int mask=0;mask<32;mask++){vector<int> v;for(int j=0;j<5;j++)if(mask>>j&1)v.push_back(r[j]);ok[v.size()][code(v)]=1;}
 vector<int> pts;vector<vector<int>> cur;long long calls[7]{},tested[7]{},leaves=0;set<array<int,6>> canonical;
 auto dfs=[&](auto&&self,int start)->void{int k=pts.size();calls[k]++;if(k==6){leaves++;array<int,6> ar;copy(pts.begin(),pts.end(),ar.begin());sort(ar.begin(),ar.end());canonical.insert(ar);return;}for(int c=start;c<NP;c++){if(c==pts[1])continue;tested[k]++;vector<int> v;bool good=true;for(int j=0;j<k;j++){int r=roots[c][pts[j]];v.push_back(r);cur[j].push_back(r);if(!ok[k][code(cur[j])])good=false;}if(good&&ok[k][code(v)]){pts.push_back(c);cur.push_back(v);self(self,c+1);cur.pop_back();pts.pop_back();}for(int j=0;j<k;j++)cur[j].pop_back();}};
 for(int t=0;t<18;t++){if(!ok[1][t])continue;int b=t==17?1:17+md(-t);pts={0,b};cur={{t},{t}};dfs(dfs,1);}
 cerr<<"id "<<id<<" A "<<masks[id]<<" allowed "<<P[id].size()<<" calls";for(int k=2;k<=6;k++)cerr<<" "<<calls[k];cerr<<" tested";for(int k=2;k<=5;k++)cerr<<" "<<tested[k];cerr<<" leaves "<<leaves<<" unique "<<canonical.size()<<"\n";
 for(auto ar:canonical){cout<<id<<" "<<masks[id];for(int v:ar)cout<<" "<<v;cout<<"\n";}total+=canonical.size();}cerr<<"TOTAL "<<total<<"\n";
}
