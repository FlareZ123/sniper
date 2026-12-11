#include <array>
#include <vector>
#include <map>
#include <unordered_map>
#include <fstream>
#include <iostream>
#include <algorithm>
#include <string>
#include <cassert>
using namespace std; using H=array<int,6>;
vector<pair<int,int>> gr;
vector<H> hs,cs;
vector<int> cnt,touched,idx,ptr{0},val;
unordered_map<int,int> cm;
int enc(H a){int t=0;for(int x:a)t=(t<<5)+x;return t;}
H canon(H a){for(auto [l,r]:gr)sort(a.begin()+l,a.begin()+r);return a;}
void comps(int k,int left,H&h,vector<H>&a){if(k==5){h[5]=left;if(canon(h)==h)a.push_back(h);return;}for(int x=0;x<=left;x++){h[k]=x;comps(k+1,left-x,h,a);}}
void nearc(int k,int left,int rem,int inc,const H&h,H&a){
 if(k==5){int d=left-h[5];if(left<0||d>inc||-d>rem)return;a[5]=left;int j=cm.at(enc(canon(a)));if(cnt[j]++==0)touched.push_back(j);return;}
 int rest=0;for(int j=k+1;j<6;j++)rest+=h[j];
 int lo=max({0,h[k]-rem,left-rest-inc}),hi=min({left,h[k]+inc,left-rest+rem});
 for(int x=lo;x<=hi;x++){a[k]=x;int d=x-h[k];nearc(k+1,left-x,rem-max(0,-d),inc-max(0,d),h,a);}
}
void writev(const string&name,const vector<int>&v){ofstream f(name,ios::binary);f.write((char*)v.data(),v.size()*4);}
int main(int argc,char**argv){assert(argc>=3);int p=stoi(argv[1]);string cuts=argv[2],name="ball_"+to_string(p)+"_"+cuts;int old=1;for(char c:cuts){int j=c-'0';assert(j>=2&&j<=5&&j>old);gr.push_back({old,j});old=j;}gr.push_back({old,6});H h{},a{};comps(0,19,h,hs);comps(0,p,h,cs);for(int i=0;i<(int)cs.size();i++)cm.emplace(enc(cs[i]),i);cnt.resize(cs.size());int t=(p+10)/2;for(auto&h:hs){nearc(0,p,19-t,p-t,h,a);sort(touched.begin(),touched.end());for(int j:touched){idx.push_back(j);val.push_back(cnt[j]);cnt[j]=0;}touched.clear();ptr.push_back(idx.size());}writev(name+".idx",idx);writev(name+".ptr",ptr);writev(name+".val",val);cerr<<name<<" hist "<<hs.size()<<" centers "<<cs.size()<<" nz "<<idx.size()<<'\n';}
