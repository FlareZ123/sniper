// Eleven active types: complete capacity/first-moment census and exact packing-shadow sieve.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <map>
#include <tuple>
#include <vector>
using namespace std; using A=array<int,3>; using H=array<int,6>; using ull=unsigned long long; using U=__uint128_t;
struct Shadow{H h;int star,chi;U split;}; vector<Shadow> sh[21];
vector<A>T; A m; int Ucap[21],ord[21],pref[22],S[11],N[11];
ull cs=0,ms=0,gs=0,profiles=0,known=0,shadowFail=0,remain=0,selected=0,maxD=0;
ull purefail=0,nonpurefail=0,sparsefail=0,totalpurefail=0;
ull fails[21][7]={},targets[21][7][101]={},anchorPass[21][7]={};
map<array<int,12>,bool> cache;
FILE* out=nullptr;
FILE* rest=nullptr;
void load(int k,const char* dir){char path[256];snprintf(path,sizeof(path),"%s/shadow%d.txt",dir,k);ifstream f(path);assert(f);H h;int z,ch;ull a,b;while(f>>h[0]>>h[1]>>h[2]>>h[3]>>h[4]>>h[5]>>z>>ch>>a>>b)sh[k].push_back({h,z,ch,(U(a)<<64)|b});assert(f.eof()&&!sh[k].empty());}
bool dominance(const H&base,const H&final,int d){int a=0,b=0;for(int j=5;j>=1;j--){a+=base[j];b+=final[j];if(a<b)return false;if(j>d){int q=0;for(int r=j-d;r<=5;r++)q+=final[r];if(a>q)return false;}}return true;}
bool shadowOK(int k,int z,int d,const H&h,int n1,int n2){array<int,12> key{};key[0]=k;key[1]=z;key[2]=d;for(int j=0;j<6;j++)key[j+3]=h[j];key[9]=min(n1,n2);key[10]=max(n1,n2);auto it=cache.find(key);if(it!=cache.end())return it->second;bool ok=false;for(const auto&a:sh[k]){if(a.star>z||!dominance(a.h,h,d))continue;if(z<=4&&a.chi>z)continue;if(z==3){int E=a.h[0]-k;int lo=max(0,E-n2),hi=min(E,n1);if(lo>hi)continue;bool pass=false;for(int i=lo;i<=hi;i++)if(a.split>>i&1){pass=true;break;}if(!pass)continue;}ok=true;break;}cache[key]=ok;return ok;}
ull choose(int n,int k){if(k<0||k>n)return 0;ull a=1;for(int j=1;j<=k;j++)a=a*(n-j+1)/j;return a;}
ull orb(int k,int z){if(k==14){if(z==2)return 5;if(z==3)return 1795;return 116687;}if(k==15){if(z==3)return 1;return 2183;}if(k==16){if(z==4)return 11;return 16884;}return 2649;}
void test(){ull id=profiles++; // fixed iteration order; no profile generated twice
 for(int c=0;c<3;c++)if(m[c]<11){sparsefail++;return;}
 int pure=0;for(int i=0;i<11;i++){int nonzero=(T[S[i]][0]>0)+(T[S[i]][1]>0)+(T[S[i]][2]>0);if(nonzero==1){pure+=N[i];if(N[i]>12){purefail++;return;}}if(nonzero==2&&N[i]>15){nonpurefail++;return;}}
 if(pure>17){totalpurefail++;return;}
 for(int c=0;c<3;c++){int z=0,k=0;for(int i=0;i<11;i++)if(!T[S[i]][c]){z++;k=max(k,N[i]);}if(z==1&&k>12){known++;return;}}
 tuple<ull,int,int,int,int> best{~0ull,99,99,99,99};bool has=false;
 for(int c=0;c<3;c++){H h{};vector<int> zeros;for(int i=0;i<11;i++){h[T[S[i]][c]]+=N[i];if(!T[S[i]][c])zeros.push_back(i);}int z=zeros.size();for(int i:zeros){int k=N[i];if(k<14)continue;assert(k<=17);int d=100-5*k-m[c];assert(d>=0);int eff=z;int a=0,b=0;vector<int>quota;int extremes=0,extCount=0;for(int j:zeros)if(j!=i){int nonzero=(T[S[j]][0]>0)+(T[S[j]][1]>0)+(T[S[j]][2]>0);if(nonzero==1){extremes+=N[j];extCount++;}else quota.push_back(N[j]);}if(extCount)quota.push_back(extremes);eff-=extCount==2;assert(eff==int(quota.size())+1);if(eff==3){a=quota[0];b=quota[1];}if(!shadowOK(k,eff,d,h,a,b)){shadowFail++;fails[k][z]++;return;}has=true;best=min(best,tuple{orb(k,eff)*choose(100-5*k,d),-k,d,c,i});}}
 remain++; if(!has){if(rest){fprintf(rest,"%llu 0 0 0 0 0",id);for(int a:m)fprintf(rest," %d",a);for(int a:S)fprintf(rest," %d",a);for(int a:N)fprintf(rest," %d",a);fputc('\n',rest);}return;}selected++;auto [score,kk,d,c,i]=best;int k=-kk,z=0;for(int j=0;j<11;j++)z+=T[S[j]][c]==0;targets[k][z][d]++;anchorPass[k][z]++;
 if(out){fprintf(out,"%llu %d %d %d %d %d",id,k,z,d,c,i);for(int a:m)fprintf(out," %d",a);for(int a:S)fprintf(out," %d",a);for(int a:N)fprintf(out," %d",a);fputc('\n',out);}
}
void dfs(int i,int D,A d){if(i==10){int s=S[i];if(D<Ucap[s]&&d==A{D*T[s][0],D*T[s][1],D*T[s][2]}){N[i]=Ucap[s]-D;test();}return;}
 int s=S[i],hi=min(D,Ucap[s]-1);for(int c=0;c<3;c++)if(T[s][c])hi=min(hi,d[c]/T[s][c]);
 for(int z=0;z<=hi;z++){int rem=D-z;A dd={d[0]-z*T[s][0],d[1]-z*T[s][1],d[2]-z*T[s][2]};bool ok=true;for(int c=0;c<3;c++){int l=5,u=0;for(int j=i+1;j<11;j++){l=min(l,T[S[j]][c]);u=max(u,T[S[j]][c]);}if(dd[c]<l*rem||dd[c]>u*rem){ok=false;break;}}if(!ok)continue;N[i]=Ucap[s]-z;dfs(i+1,rem,dd);}
}
void support(int i,int n,int w,A b){int need=11-n;if(!need){cs++;if(b[0]<6*m[0]||b[1]<6*m[1]||b[2]<6*m[2])return;ms++;int D=w-120;assert(D>=0);maxD=max(maxD,ull(D));ull old=profiles;dfs(0,D,{b[0]-6*m[0],b[1]-6*m[1],b[2]-6*m[2]});gs+=profiles>old;return;}if(i+need>21||w+pref[i+need]-pref[i]<120)return;for(int j=i;j<=21-need;j++){int t=ord[j];if(Ucap[t]==0||w+pref[j+need]-pref[j]<120)break;S[n]=t;support(j+1,n+1,w+Ucap[t],{b[0]+T[t][0]*Ucap[t],b[1]+T[t][1]*Ucap[t],b[2]+T[t][2]*Ucap[t]});}}
int main(int argc,char**argv){assert(argc==3||argc==4);if(argc==4){rest=fopen(argv[3],"w");assert(rest);}for(int k=14;k<=17;k++)load(k,argv[1]);out=fopen(argv[2],"w");assert(out);for(int a=0;a<6;a++)for(int b=0;b<6-a;b++)T.push_back({a,b,5-a-b});int triples=0;for(int a=0;a<=33;a++)for(int b=a;b<=(100-a)/2;b++){m={a,b,100-a-b};triples++;for(int t=0;t<21;t++){Ucap[t]=120;for(int c=0;c<3;c++)if(T[t][c])Ucap[t]=min(Ucap[t],m[c]/T[t][c]);ord[t]=t;}sort(ord,ord+21,[](int a,int b){return Ucap[a]>Ucap[b]||(Ucap[a]==Ucap[b]&&a<b);});pref[0]=0;for(int i=0;i<21;i++)pref[i+1]=pref[i]+Ucap[ord[i]];support(0,0,0,{0,0,0});}fclose(out);if(rest)fclose(rest);assert(triples==884&&cs==1650867&&ms==56445&&gs==39947&&profiles==3254548);assert(sparsefail+purefail+nonpurefail+totalpurefail+known+shadowFail+remain==profiles);printf("prior sparse=%llu pure=%llu nonpure=%llu totalpure=%llu\n",sparsefail,purefail,nonpurefail,totalpurefail);printf("triples=%d cap=%llu moment-cap=%llu groups=%llu profiles=%llu maxD=%llu known_single_zero=%llu shadow_excluded=%llu remain=%llu selected=%llu cache=%zu\n",triples,cs,ms,gs,profiles,maxD,known,shadowFail,remain,selected,cache.size());for(int k=14;k<=17;k++)for(int z=1;z<=6;z++)if(fails[k][z]||anchorPass[k][z]){printf("k=%d z=%d shadow_fail=%llu chosen=%llu\n",k,z,fails[k][z],anchorPass[k][z]);for(int d=0;d<=100;d++)if(targets[k][z][d])printf("  d=%d profiles=%llu\n",d,targets[k][z][d]);}}
