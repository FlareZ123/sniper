#include <bits/stdc++.h>
using namespace std;
// Exact necessary condition for a profile with net upward crossing at every level.
// First and last levels good guarantee this in the original word.  We only use
// witness endpoints with q>=2 to keep witness starts away from clipped boundary.
struct Check {
 vector<int>d,w;vector<long long> tried,survive;long long cap=10000000,total=0;bool limit=false,found=false;
 bool admissible(const vector<int>&p,int k){
  vector<int> pre(p.size()+1,0),poss(k,0);for(int i=0;i<(int)p.size();i++)pre[i+1]=pre[i]+p[i];
  for(int t=0;t+1<(int)p.size();t++){int q=p[t];if(q<2||p[t+1]!=q+1||poss[q]>=w[q])continue;int r=q-1;bool lower=false,upper=false;for(int s=t-1;s>=0;s--){if(p[s]==0)lower=true;if(p[s]==k)upper=true;if(p[s]!=r)continue;int b=-1-(pre[t]-pre[s]-r*(t-s));if(b==0||(b<0&&lower)||(b>0&&upper)){poss[q]++;break;}}}
  for(int q=2;q<k;q++)if(poss[q]<w[q])return false;return true;
 }
 void stage(vector<int>const&p,int k){
  if(limit||found)return;if(++total>cap){limit=true;return;}tried[k]++;if(!admissible(p,k))return;survive[k]++;if(k==(int)d.size()){found=true;return;}
  vector<int> visits;for(int i=0;i<(int)p.size();i++)if(p[i]==k)visits.push_back(i);assert((int)visits.size()==d[k-1]+1);vector<int> loops(visits.size());
  auto rec=[&](auto&&self,int pos,int left)->void{if(limit||found)return;if(pos+1==(int)loops.size()){loops[pos]=left;vector<int>n;n.reserve(p.size()+2*d[k]+1);int j=0;for(int x:p){n.push_back(x);if(x==k){for(int z=0;z<loops[j];z++){n.push_back(k+1);n.push_back(k);}j++;}}n.push_back(k+1);stage(n,k+1);return;}for(int x=0;x<=left;x++){loops[pos]=x;self(self,pos+1,left-x);}};
  rec(rec,0,d[k]);
 }
 int run(){if(d.size()<3||w.front()!=d.front()+1||w.back()!=d.back()+1)return 3;tried.assign(d.size()+1,0);survive=tried;vector<int>p{0};for(int i=0;i<d[0];i++){p.push_back(1);p.push_back(0);}p.push_back(1);stage(p,1);if(limit)return 2;return found?1:0;}
};
int main(int argc,char**argv){string line;while(getline(cin,line)){if(line.empty()||line[0]=='#')continue;Check c;if(argc>1)c.cap=atoll(argv[1]);int d,w;istringstream ss(line);while(ss>>d>>w){assert(d>=0&&w>=0&&w<=d+1);c.d.push_back(d);c.w.push_back(w);}int r=c.run();cout<<r<<" total "<<c.total<<" levels";for(int i=1;i<(int)c.tried.size();i++)cout<<" "<<c.tried[i]<<"/"<<c.survive[i];cout<<"\n"<<flush;}}
