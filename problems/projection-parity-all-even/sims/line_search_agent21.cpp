#include <bits/stdc++.h>
using namespace std; using M=uint64_t; using V=array<int,3>;
int N,cap,best; M full; vector<V> P;
vector<vector<M>> cons; vector<M> flat; uint64_t nodes=0,propcnt=0,fail=0; bool stopfirst=false; vector<int> deg;
V sub(V a,V b){return {a[0]-b[0],a[1]-b[1],a[2]-b[2]};}
V cross(V a,V b){return {a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]};}
int dot(V a,V b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
V prim(V a){int g=gcd(gcd(abs(a[0]),abs(a[1])),abs(a[2]));if(!g)return {0,0,0};for(int z:a)if(z){if(z<0)g=-g;break;}for(int&z:a)z/=g;return a;}
int pc(M m){return __builtin_popcountll(m);} M bit(int i){return M(1)<<i;}
int first(M a){return __builtin_ctzll(a);}
// All possible defects modulo 2 of a line containing s selected and u undecided points.
int possible(int s,int u){if(u==0)return 1<<((s>0)?(s-1)%2:0);if(s==0&&u==1)return 1;return 3;}
void setup(bool plane=false){N=P.size();assert(N<=64);full=N==64?~M(0):(bit(N)-1);deg.assign(N,0);set<V> ds;for(int i=0;i<N;i++)for(int j=0;j<i;j++)ds.insert(prim(sub(P[i],P[j])));if(plane){vector<V> old(ds.begin(),ds.end());ds.clear();for(int i=0;i<(int)old.size();i++)for(int j=0;j<i;j++){V v=prim(cross(old[i],old[j]));if(v!=V{0,0,0})ds.insert(v);}}
 for(V v:ds){map<V,M> mm;for(int i=0;i<N;i++){V k=plane?V{dot(v,P[i]),0,0}:cross(v,P[i]);mm[k]|=bit(i);}vector<M> g;for(auto [k,m]:mm)if(pc(m)>1)g.push_back(m);if(!g.empty()){sort(g.begin(),g.end());cons.push_back(g);}}
 sort(cons.begin(),cons.end());cons.erase(unique(cons.begin(),cons.end()),cons.end());sort(cons.begin(),cons.end(),[](auto&a,auto&b){M aa=0,bb=0;for(M z:a)aa|=z;for(M z:b)bb|=z;return pc(aa)<pc(bb);});for(auto&c:cons)for(M g:c)for(M m=g;m;m&=m-1)deg[first(m)]+=1;
 set<M> fs;for(int i=0;i<N;i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++){V v=cross(sub(P[i],P[k]),sub(P[j],P[k]));if(v==V{0,0,0})continue;M m=0;int b=dot(v,P[k]);for(int h=0;h<N;h++)if(dot(v,P[h])==b)m|=bit(h);fs.insert(m);}flat.assign(fs.begin(),fs.end());cerr<<"N="<<N<<" constraints="<<cons.size()<<" affine planes="<<flat.size()<<"\n";
}
bool span(M m){if(pc(m)<4)return false;int i=first(m);m&=m-1;int j=first(m);m&=m-1;V v=sub(P[j],P[i]);V w={0,0,0};for(M a=m;a;a&=a-1){w=cross(v,sub(P[first(a)],P[i]));if(w!=V{0,0,0})break;}if(w==V{0,0,0})return false;for(M a=m;a;a&=a-1)if(dot(w,sub(P[first(a)],P[i])))return true;return false;}
// Fixed-point propagation. Each group in a direction is disjoint from all others.
bool propagate(M&yes,M&no){for(;;){M prev= yes|no,U=full&~prev;int sy=pc(yes),su=pc(U);if(sy>cap||sy+su<4||!span(full&~no))return false;if(sy==cap)no|=U;if(sy+su==4)yes|=U;if(su==0)return sy%2==0&&span(yes);if(su==1){if(sy%2)yes|=U;else no|=U;}
 for(auto&c:cons){int parity=0,unknown=0;M last=0;int ls=0,lu=0;for(M g:c){int s=pc(g&yes),u=pc(g&~(yes|no)),p=possible(s,u);if(p==3){if(++unknown>1)break;last=g;ls=s;lu=u;}else if(p==2)parity^=1;}
 if(unknown==0){if(parity)return false;}
 else if(unknown==1){M um=last&~(yes|no);if(lu==1){assert(ls>0);int cur=(ls-1)%2;if(cur==parity)no|=um;else yes|=um;}else if(lu==2&&ls==0&&parity==1)yes|=um;}
 }
 if((yes&no)||pc(yes)>cap)return false;if((yes|no)==prev)return true;propcnt++;}}
bool valid(M m){if(pc(m)%2||!span(m))return false;for(auto&c:cons){int s=0;for(M g:c){int k=pc(m&g);if(k)s^=(k-1)%2;}if(s)return false;}return true;}
void dfs(M yes,M no){nodes++;if((nodes&((1<<20)-1))==0)cerr<<"nodes="<<nodes<<" prop="<<propcnt<<" fail="<<fail<<" cap="<<cap<<"\n";if(!propagate(yes,no)){fail++;return;}if(valid(yes)){best=pc(yes);cerr<<"SOLUTION "<<best<<" nodes="<<nodes<<"\n";cout<<"mask="<<yes<<" points:";for(int i=0;i<N;i++)if(yes&bit(i))cout<<" ("<<P[i][0]<<","<<P[i][1]<<","<<P[i][2]<<")";cout<<endl;cap=best-2;if(stopfirst)exit(0);return;}M U=full&~(yes|no);if(!U||pc(yes)>=cap)return;
 vector<int> score(N);for(auto&c:cons){int p=0,un=0;M um=0;for(M g:c){int z=possible(pc(g&yes),pc(g&U));if(z==3){un++;um|=g&U;}else if(z==2)p^=1;}if(un<=2&&un>=1)for(M a=um;a;a&=a-1)score[first(a)]+= (un==1?10:4)+(p?2:0);}
 int i=-1,val=-1;for(M a=U;a;a&=a-1){int j=first(a),v=score[j]*10+deg[j];if(v>val){i=j;val=v;}}assert(i>=0);dfs(yes,no|bit(i));dfs(yes|bit(i),no);}
int main(int argc,char**argv){string mode=argc>1?argv[1]:"lift40";if(mode=="lift40"||mode=="lift40o"){vector<array<int,2>> A={{0,-1},{3,-1},{-4,0},{0,0},{6,0},{-1,1},{2,1},{0,2}};for(int k:{-16,-9,9,12,16})for(auto p:A)P.push_back({k*p[0],k*p[1],k});if(mode=="lift40o")P.push_back({0,0,0});}else if(mode=="grid4"){for(int x=0;x<4;x++)for(int y=0;y<4;y++)for(int z=0;z<4;z++)P.push_back({x,y,z});}else if(mode=="stdin"){int x,y,z;while(cin>>x>>y>>z)P.push_back({x,y,z});}else return 2;bool plane=argc>2&&string(argv[2])=="plane";setup(plane);cap=argc>3?atoi(argv[3]):N;best=N+2;stopfirst=argc>4&&string(argv[4])=="first";dfs(0,0);cerr<<"COMPLETE nodes="<<nodes<<" fail="<<fail<<" propagation="<<propcnt<<" best="<<(best<=N?to_string(best):"none")<<"\n";}
