#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
struct Move { int x,y; bool hor; vector<int> c; };
int k,W,N,variant; vector<unsigned char> occ,avail,inside; vector<int> cells,dirs,deg,seen,queuebuf; int stamp=0,zeros=0,ones=0; vector<pair<int,int>> path; uint64_t nodes=0,prunes=0,cap; int deepest=0; bool stopped=false;
vector<int> completions(int x,int y){vector<int> c;auto filled=[&](int p){return occ[p]||p==x||p==y;};for(int z:{x,y})for(int p:{z,z-1,z-W,z-W-1})if(filled(p)&&filled(p+1)&&filled(p+W)&&filled(p+W+1)&&find(c.begin(),c.end(),p)==c.end())c.push_back(p);return c;}
bool allowed(const vector<int>& c,const vector<int>& prev){if(prev.empty())return true;for(int p:c){bool ok=false;for(int q:prev)if(p/W!=q/W&&p%W!=q%W){ok=true;break;}if(!ok)return false;}return true;}
vector<Move> moves(int h,bool hor,const vector<int>& prev){vector<Move> out;bool force=false;for(int d:dirs){int x=h+d;if(occ[x])continue;for(int e:dirs){int y=x+e;if(occ[y])continue;bool oh=abs(e)==1;auto c=completions(x,y);if(c.empty()){if(oh==hor||force)continue;}else{if(!allowed(c,prev))continue;if(!force){out.clear();force=true;}}out.push_back({x,y,oh,move(c)});}}return out;}
void countdeg(int d,int s){zeros+=s*(d==0);ones+=s*(d==1);}
void remove_vertex(int p){countdeg(deg[p],-1);avail[p]=0;for(int d:dirs){int q=p+d;if(avail[q]){countdeg(deg[q],-1);--deg[q];countdeg(deg[q],1);}}}
void insert_vertex(int p){avail[p]=1;deg[p]=0;for(int d:dirs){int q=p+d;if(avail[q]){++deg[p];countdeg(deg[q],-1);++deg[q];countdeg(deg[q],1);}}countdeg(deg[p],1);}
// After deleting connected vertices oldh,x from a connected residual graph,
// every surviving component touches a deleted vertex. Test that all surviving
// neighbors of deleted vertices belong to the component of newh.
bool connected_after(int newh,int oldh,int x){int targets[8],nt=0;for(int p:{oldh,x}){if(p<0)continue;for(int d:dirs){int q=p+d;if(avail[q]&&q!=newh&&find(targets,targets+nt,q)==targets+nt)targets[nt++]=q;}}if(!nt)return true;if(stamp>2000000000){fill(seen.begin(),seen.end(),0);stamp=0;}++stamp;int head=0,tail=1;queuebuf[0]=newh;seen[newh]=stamp;while(head<tail){int p=queuebuf[head++];for(int d:dirs){int q=p+d;if(avail[q]&&seen[q]!=stamp){seen[q]=stamp;queuebuf[tail++]=q;for(int i=0;i<nt;i++)if(targets[i]==q){targets[i]=targets[--nt];if(!nt)return true;break;}}}}return false;}
bool feasible(int h,int rem,int oldh,int x){if(!rem)return true;if(zeros||ones-(deg[h]==1)>1)return false;return connected_after(h,oldh,x);}
bool dfs(int h,bool hor,const vector<int>& prev,int rem,int oldh,int x){if(++nodes>cap){stopped=true;return false;}int depth=int(path.size());if(depth>deepest)deepest=depth;if(!rem)return true;if(!feasible(h,rem,oldh,x)){++prunes;return false;}auto ms=moves(h,hor,prev);for(auto& m:ms){if(!inside[m.x]||!inside[m.y])continue;occ[m.x]=occ[m.y]=1;remove_vertex(h);remove_vertex(m.x);path.emplace_back(m.x,m.y);const auto& next=(variant||!m.c.empty())?m.c:prev;if(dfs(m.y,m.hor,next,rem-2,h,m.x))return true;path.pop_back();insert_vertex(m.x);insert_vertex(h);occ[m.x]=occ[m.y]=0;if(stopped)return false;}return false;}
int main(int argc,char**argv){if(argc<3)return 2;k=atoi(argv[1]);variant=atoi(argv[2]);cap=argc>3?stoull(argv[3]):numeric_limits<uint64_t>::max();if(k<2||k%2||k>1000||(variant!=0&&variant!=1))return 2;W=k+8;N=W*W;occ.resize(N);inside.resize(N);avail.resize(N);deg.resize(N);seen.resize(N);queuebuf.resize(N);dirs={1,-1,W,-W};for(int r=4;r<k+4;r++)for(int c=4;c<k+4;c++){int p=r*W+c;inside[p]=avail[p]=1;cells.push_back(p);}for(int p:cells){for(int d:dirs)deg[p]+=avail[p+d];countdeg(deg[p],1);}bool found=false;for(int r=4;r<4+(k+1)/2&&!found&&!stopped;r++)for(int c=4;c<k+3&&!found&&!stopped;c++){int x=r*W+c,y=x+1;occ[x]=occ[y]=1;remove_vertex(x);path={{x,y}};found=dfs(y,true,{},k*k-2,-1,x);if(!found){insert_vertex(x);occ[x]=occ[y]=0;path.clear();}}cout<<"k="<<k<<" variant="<<variant<<" found="<<found<<" stopped="<<stopped<<" nodes="<<nodes<<" prunes="<<prunes<<" deepest="<<deepest<<"\n";if(found)for(auto [x,y]:path)cout<<x/W-4<<" "<<x%W-4<<" "<<y/W-4<<" "<<y%W-4<<"\n";}
