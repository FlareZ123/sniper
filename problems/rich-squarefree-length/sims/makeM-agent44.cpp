#include "faststate-agent44.hpp"
#include <iostream>
#include <fstream>
#include <cstdint>
using namespace std;
constexpr uint64_t H0=14695981039346656037ULL;
uint64_t step(uint64_t h,int c){return h*1099511628211ULL^(c+1);}
int m=8,bucket=0,buckets=64,depth=12;uint64_t cores=0,nodes=0,words=0;uint64_t hist[400]{};ofstream out;
int extend(RichState&s){++words;int ans=s.s.size();for(int c=0;c<m;++c)if(s.append('0'+c)){ans=max(ans,extend(s));s.pop();}return ans;}
void dfs(RichState&s,int k,uint64_t hash){if((int)s.s.size()==depth&&(hash>>32)%buckets!=(unsigned)bucket)return;++nodes;
 if(k==m-1&&((int)s.s.size()>=depth||bucket==0)){
  ++cores;bool ok=s.append('0'+k);assert(ok);int v=extend(s);s.pop();assert(v<400);uint16_t len=v;out.write(reinterpret_cast<char*>(&hash),sizeof hash);out.write(reinterpret_cast<char*>(&len),sizeof len);++hist[v];
 }
 for(int c=0;c<min(k+1,m-1);++c)if(s.append('0'+c)){dfs(s,max(k,c+1),step(hash,c));s.pop();}}
int main(int argc,char**argv){assert(argc==5);m=stoi(argv[1]);bucket=stoi(argv[2]);buckets=stoi(argv[3]);out.open(argv[4],ios::binary);assert(out);RichState s;dfs(s,0,H0);cout<<"m "<<m<<" bucket "<<bucket<<" of "<<buckets<<" cores "<<cores<<" fullwords "<<words<<"\n";for(int l=0;l<400;++l)if(hist[l])cout<<l<<" "<<hist[l]<<"\n";}
