#include <bits/stdc++.h>
using namespace std;using U=uint64_t;
int mu,c,b,e,m,target;vector<pair<int,int>> E;vector<int>L;vector<vector<unsigned char>> typ; U cases=0,upperpass=0,exactpass=0,bad=0;map<pair<int,int>,U> fails; vector<U> failvals; ofstream fout;
U tri(int l){return U(l)*(l+1)/2;}
U exact(){
 int B=1<<b;vector<U> all(B,1),conn(B),cut(B,1);vector<vector<U>> cc(B);
 for(int s=1;s<B;s++)for(int i=0;i<e;i++)if(typ[s][i]==2)all[s]*=1+tri(L[i]);
 U ans=0;for(int l:L)ans+=tri(l);
 for(int s=1;s<B;s++){
  U z=all[s];int a=s&-s;
  for(int t=(s-1)&s;t;t=(t-1)&s)if(t&a){int u=s^t;if(!conn[t])continue;U p=conn[t]*all[u];for(int i=0;i<e&&p;i++)if(typ[t][i]==1&&typ[u][i]==1)p*=tri(L[i]);assert(z>=p);z-=p;}
  conn[s]=z;for(int i=0;i<e;i++)if(typ[s][i]==1)z*=L[i]+1;ans+=z;
 }
 return ans;
}
void check(){
 cases++;U ans=0;for(int l:L)ans+=tri(l);U threshold=1ULL<<(m-1);
 for(int s=1;s<(1<<b)&&ans<=threshold;s++){
  U z=1;for(int i=0;i<e;i++){int t=typ[s][i];if(t==1)z*=L[i]+1;else if(t==2)z*=1+tri(L[i]);}ans+=z;
 }
 if(ans<=threshold){upperpass++;return;}
 U z=exact();if(z<=threshold){exactpass++;return;}
 bad++;fails[{mu,m}]++;failvals.push_back(z);fout<<c<<" "<<b<<" "<<e;for(int i=0;i<e;i++)fout<<" "<<E[i].first<<" "<<E[i].second<<" "<<L[i];fout<<"\n";
 if(fails[{mu,m}]<=4){cerr<<"FAIL mu="<<mu<<" c="<<c<<" m="<<m<<" b="<<b<<" N="<<z<<" half="<<threshold<<" edges ";for(int i=0;i<e;i++)cerr<<E[i].first<<","<<E[i].second<<":"<<L[i]<<" ";cerr<<"\n";}
}
void gen(int i,int rem,int extra){
 if(i==e){if(!rem)check();return;}
 int lo=0;if(i&&E[i]==E[i-1])lo=max(1,L[i-1]);
 int hi=rem;if(m>=12)hi=min(hi,3-extra);
 if(m>=12&&rem>e-i+2-extra)return;
 for(int l=lo;l<=hi;l++) {int ex=extra+max(0,l-1);if(m>=12&&ex>2)continue;L[i]=l;gen(i+1,rem-l,ex);}
}
int main(int argc,char**argv){assert(argc==3);ifstream f(argv[1]);fout.open(argv[2]);assert(f&&fout);int ks=0;while(f>>mu>>c>>b>>e){E.resize(e);for(auto &[u,v]:E)f>>u>>v;L.resize(e);typ.assign(1<<b,vector<unsigned char>(e));for(int s=1;s<(1<<b);s++)for(int i=0;i<e;i++)typ[s][i]=(s>>E[i].first&1)+(s>>E[i].second&1);m=c+2;U a=cases,bb=bad;gen(0,m-b,0);ks++;if(ks%10==0||bad!=bb)cerr<<"progress "<<ks<<" mu="<<mu<<" c="<<c<<" b="<<b<<" cases="<<cases<<" bad="<<bad<<"\n";}
 cout<<"cases "<<cases<<" upperpass "<<upperpass<<" exactpass "<<exactpass<<" bad "<<bad<<"\n";for(auto [k,v]:fails)cout<<"mu,m "<<k.first<<","<<k.second<<": "<<v<<"\n";sort(failvals.begin(),failvals.end());assert(ks==89&&cases==161014&&upperpass==160877&&exactpass==132&&bad==5);assert((failvals==vector<U>{24,26,131,131,135}));assert((fails==map<pair<int,int>,U>{{{2,5},2},{{3,8},3}}));}
