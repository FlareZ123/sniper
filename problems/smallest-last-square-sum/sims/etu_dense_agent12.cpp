#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
int n,dd,sz[3],ofs[3],matchct[3]; bool augmented=false;
Mask rows[16];int rem[16];long long nodes=0, graphs=0;int worst=0, bad=0;long long configs=0;vector<int> best;
int pc(Mask x){return __builtin_popcount(x);}
bool addok(int i,int j){
 // A new edge may close one triangle only, and the other two edges must not already lie in any triangle.
 Mask common=rows[i]&rows[j]; if(pc(common)>1)return false;
 if(common){int k=__builtin_ctz(common);if((rows[i]&rows[k])||(rows[j]&rows[k]))return false;}
 return true;
}
void add(int i,int j){rows[i]|=1u<<j;rows[j]|=1u<<i;--rem[i];--rem[j];}
void del(int i,int j){rows[i]^=1u<<j;rows[j]^=1u<<i;++rem[i];++rem[j];}
int greedy(Mask s,vector<int>&memo){if(!s)return 0;int&ret=memo[s];if(ret>=0)return ret;int d=100;Mask tmp=s,vs=0;while(tmp){int v=__builtin_ctz(tmp);tmp&=tmp-1;int dv=pc(rows[v]&s)+(augmented&&v==0);if(dv<d){d=dv;vs=0;}if(dv==d)vs|=1u<<v;}ret=0;while(vs){int v=__builtin_ctz(vs);vs&=vs-1;ret=max(ret,greedy(s^(1u<<v),memo));}return ret+=d*d;}
void done(){for(int i=0;i<n;++i){assert(pc(rows[i])==(i<3?sz[i]+2:dd));for(int j=i+1;j<n;++j)if(rows[i]>>j&1)assert(pc(rows[i]&rows[j])<=1);}++graphs;vector<int>memo(1u<<n,-1);int D=greedy((1u<<n)-1,memo);if(D>worst){worst=D;best.assign(rows,rows+n);}if((augmented&&D>94)||(!augmented&&3*D>n*dd*dd)){++bad; if(bad<10)cerr<<"BAD D="<<D<<" n="<<n<<"\n";} }
void solve(int i){++nodes;while(i<n&&rem[i]==0)++i;if(i==n){done();return;}int a=(i<ofs[1]?0:i<ofs[2]?1:2);if(a==2)return;
 vector<int>can;for(int j=ofs[a+1];j<n;++j)if(rem[j]>0&&addok(i,j))can.push_back(j);if((int)can.size()<rem[i])return;
 int need=rem[i];
 function<void(int,int)> sub=[&](int pos,int left){if(!left){
  for(int j=i+1;j<n;++j)if(rem[j]>0){int kpart=(j<ofs[1]?0:j<ofs[2]?1:2);int cap=0;for(int k=i+1;k<n;++k){int kp=(k<ofs[1]?0:k<ofs[2]?1:2);if(kp!=kpart&&rem[k]>0&&!(rows[j]>>k&1)&&addok(j,k))++cap;}if(cap<rem[j])return;}
  solve(i+1);return;
 }
 for(int p=pos;p+(left-1)<(int)can.size();++p){int j=can[p];if(rem[j]>0&&addok(i,j)){add(i,j);sub(p+1,left-1);del(i,j);}}
 };
 sub(0,need);
}
int main(int argc,char**argv){if(argc!=5)return 2;dd=stoi(argv[1]);sz[0]=stoi(argv[2]);sz[1]=stoi(argv[3]);sz[2]=stoi(argv[4]);n=3+sz[0]+sz[1]+sz[2];augmented=(dd==5 && sz[0]==2);ofs[0]=3;ofs[1]=3+sz[0];ofs[2]=ofs[1]+sz[1];
 if(!((dd==5&&sz[0]==2&&sz[1]==3&&sz[2]==3)||(dd==5&&sz[0]==3&&sz[1]==3&&sz[2]==3)||(dd==6&&sz[0]==4&&sz[1]==4&&sz[2]==4)))return 2;
 for(int a=0;a<=sz[0]/2;++a)for(int b=0;b<=sz[1]/2;++b)for(int c=0;c<=sz[2]/2;++c){if(sz[0]==sz[1]&&a>b)continue;if(sz[1]==sz[2]&&b>c)continue;matchct[0]=a;matchct[1]=b;matchct[2]=c;
  fill(rows,rows+n,0);fill(rem,rem+n,dd);for(int i=0;i<3;++i)rem[i]=sz[i]+2;
  for(int i=0;i<3;++i)for(int j=i+1;j<3;++j)add(i,j);
  for(int a1=0;a1<3;++a1){for(int j=ofs[a1];j<ofs[a1]+sz[a1];++j)add(a1,j);for(int t=0;t<matchct[a1];++t)add(ofs[a1]+2*t,ofs[a1]+2*t+1);}
  long long g=graphs,nod=nodes;solve(3);++configs;cerr<<"matching "<<a<<b<<c<<" graphs "<<graphs-g<<" nodes "<<nodes-nod<<"\n";
 }
 cout<<"n="<<n<<" d="<<dd<<" augmented="<<augmented<<" configs="<<configs<<" nodes="<<nodes<<" graphs="<<graphs<<" worst="<<worst<<" bad="<<bad<<"\n";if(!best.empty()){for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(best[i]>>j&1)cout<<i<<","<<j<<" ";cout<<"\n";}
 return bad!=0;
}
