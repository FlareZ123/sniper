// Exact exclusion of degree twelve in a seven-vertex tight local cover.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}const int N=127;
vector<int>E;int id[128];U inc[128],disj[128];
struct Pair {int u,v,s; U both,avoid;vector<pair<U,U>>sw;unordered_set<U>shapes;};vector<Pair>P;
vector<U> shapes(int V){vector<U>H;for(int s=V;s;s=(s-1)&V){int k=pc(s);if(k==4)H.push_back(1ull<<id[s]);if(k==5){U h=0;for(int e:E)if((e&s)==e)h|=1ull<<id[e];H.push_back(h);for(int a=s;a;a=(a-1)&s)if(pc(a)==2){U z=0;int b=s^a;for(int c=b;c;c=(c-1)&b)if(pc(c)==2)z|=1ull<<id[a|c];H.push_back(z);}}if(k==6)for(int a=s;a;a=(a-1)&s)if(pc(a)==3&&a<(s^a)){int b=s^a;U z=0;for(int x=a;x;x=(x-1)&a)if(pc(x)==2)for(int y=b;y;y=(y-1)&b)if(pc(y)==2)z|=1ull<<id[x|y];H.push_back(z);}}return H;}
vector<unordered_set<U>>sing;
void init(){fill(id,id+128,-1);for(int e=0;e<=N;e++)if(pc(e)==4){id[e]=E.size();E.push_back(e);}
 for(int s=0;s<=N;s++)for(int i=0;i<35;i++){if((E[i]&s)==s)inc[s]|=1ull<<i;if(!(E[i]&s))disj[s]|=1ull<<i;}
 for(int u=0;u<7;u++){sing.emplace_back();for(U H:shapes(N^(1<<u)))sing.back().insert(H);}
 for(int u=0;u<7;u++)for(int v=u+1;v<7;v++){int a=1<<u,b=1<<v;Pair p{u,v,a|b,inc[a|b],disj[a|b],{}, {}};for(int s=0;s<=N;s++)if(pc(s)==3&&!(s&(a|b)))p.sw.push_back({1ull<<id[s|a],1ull<<id[s|b]});for(U H:shapes(N^b))p.shapes.insert(H);P.push_back(move(p));}
}
uint64_t counts[4]={};
void admit(U H){counts[0]++;assert(pc(H)==14&&pc(H&inc[1])==12);int d[7];for(int j=0;j<7;j++){d[j]=pc(H&inc[1<<j]);if(d[j]<4||d[j]>12||d[j]==7)return;}counts[1]++;
 for(int j=0;j<7;j++)if(d[j]%2&&!sing[j].count(H&disj[1<<j]))return;counts[2]++;
 for(auto&p:P)if(pc(H&p.both)%2){U Q=H&p.avoid;for(auto[a,b]:p.sw)if(bool(H&a)!=bool(H&b))Q|=a;if(!p.shapes.count(Q))return;}counts[3]++;
}
void generate(){vector<int>in,out;for(int i=0;i<35;i++)((E[i]&1)?in:out).push_back(i);assert(in.size()==20&&out.size()==15);
 U f1=1ull<<id[30]; // {1,2,3,4}
 for(int f2:{54,102}){assert(pc(f2)==4&&!(f2&1));assert(pc(f2&30)==2||pc(f2&30)==3);U base=f1|(1ull<<id[f2]);vector<int>pick(20,0);fill(pick.begin(),pick.begin()+12,1);
  do{U H=base;for(int i=0;i<20;i++)if(pick[i])H|=1ull<<in[i];admit(H);}while(prev_permutation(pick.begin(),pick.end()));}
}
int main(){init();generate();assert(counts[0]==251940&&counts[1]==29887&&counts[2]==7885&&counts[3]==0);cout<<"No seven-vertex tight local family has degree twelve.\n";}
