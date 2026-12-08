#define main enum_main
#include "multi_rank5_agent4.cpp"
#undef main
#include <random>
#include <chrono>
#include <numeric>
#include <cmath>
#include <fstream>
int gg(int r,int s){if(s<0)return 0;int pow=1;for(int z=0;z<s;++z)pow*=3;if(!r)return pow;int v=pow,ans=0,bin=1;for(int k=0;k<=s;++k){ans+=bin*v;v/=3;bin=bin*(k+r)/(k+1);}return ans;}
int cc(int a,int j,int k){return a<j?gg(j-a,k):(1<<(a-j))*gg(0,k-a+j);}
struct Cword{W w;int a,b,score;};
vector<Cword> cand;int j,goal;long long trials=0;
mt19937_64 rng;
int score(W w){return cc(ac(w),j,S-bc(w));}
vector<W> best;
int bestscore=0;
vector<int> order;
vector<double> priorities;
vector<W> greedy(vector<W> C,double noise,double bias){
  vector<W> R;vector<W> temp;int seen[6][16]={};int total=0;
  for(W w:C){vector<W> T;assert(sp.add(temp,R,w,&T));R=move(T);temp.push_back(w);if(ac(w)>0)seen[ac(w)][bc(w)]++;total+=score(w);}
  vector<int> ord(order);double div=1.0;uniform_real_distribution<double> rnd(1e-8,1.0);
  for(size_t k=0;k<cand.size();k++){auto a=cand[k]; double val=pow(double(a.score),bias);priorities[k]=log(val)+noise*(-log(-log(rnd(rng))));}
  sort(ord.begin(),ord.end(),[](int a,int b){return priorities[a]>priorities[b];});
  for(int k:ord){auto a=cand[k];if(a.a<j-1&&seen[a.a][a.b])continue;
    if(find(C.begin(),C.end(),a.w)!=C.end())continue;
    vector<W> T;if(sp.add(C,R,a.w,&T)){R=move(T);C.push_back(a.w);seen[a.a][a.b]++;total+=a.score;}
  }
  if(total>bestscore){bestscore=total;best=C;cout<<"best m="<<m<<" j="<<j<<" S="<<S<<" score="<<total<<" budget="<<goal<<" trial="<<trials<<" words";for(W w:C)cout<<' '<<w;cout<<'\n'<<flush;}
  return C;
}
int totscore(const vector<W>& C){int total=0;for(W w:C)total+=score(w);return total;}
int main(int argc,char**argv){assert(argc>=6);m=atoi(argv[1]);j=atoi(argv[2]);S=atoi(argv[3]);long long limit=atoll(argv[4]);rng.seed(atoll(argv[5]));goal=gg(j,S);assert(2<=m&&m<=8&&3<=j&&j<=5&&S<=7);
  W marker=(1<<(m+1))-1;for(int n=2;n<=5+S;n++)for(W w=1<<n;w<1<<(n+1);w++)if(ac(w)>=1&&ac(w)<=5&&bc(w)>=1&&bc(w)<=S&&score(w)>0&&sp.add({marker},{},w))cand.push_back({w,ac(w),bc(w),score(w)});
  for(int k=0;k<(int)cand.size();k++)order.push_back(k);priorities.resize(cand.size());
  vector<W> cur={marker};int curScore=0;uniform_real_distribution<double> rnd(0.0,1.0);
  for(trials=0;trials<limit&&bestscore<=goal;trials++){
    vector<W> C={marker};if(trials%7&&cur.size()>1){C=cur;int drops=1+rng()%min<size_t>(C.size()-1,1+(trials%13==0?8:3));for(int i=0;i<drops&&C.size()>1;i++)C.erase(C.begin()+1+rng()%(C.size()-1));}
    else if(trials%3==0&&!best.empty()){C=best;int drops=1+rng()%min<size_t>(C.size()-1,6);for(int i=0;i<drops;i++)C.erase(C.begin()+1+rng()%(C.size()-1));}
    double noise=0.15+1.5*rnd(rng),bias=0.4+1.4*rnd(rng);auto newC=greedy(move(C),noise,bias);int sc=totscore(newC);
    if(sc>=curScore||rnd(rng)<0.02||trials%41==0){cur=move(newC);curScore=sc;}
    if(trials%10000==0)cerr<<m<<' '<<j<<' '<<S<<' '<<trials<<' '<<bestscore<<'/'<<goal<<'\n'<<flush;
  }cerr<<"DONE "<<m<<' '<<j<<' '<<S<<" trials="<<trials<<" best="<<bestscore<<" goal="<<goal<<'\n';return 0;
}
