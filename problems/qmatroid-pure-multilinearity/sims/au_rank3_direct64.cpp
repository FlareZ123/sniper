#include <array>
#include <vector>
#include <set>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
using S=array<int,7>;
struct F {int m,Q,poly; vector<vector<int>> M; vector<int> inv;
 F(int m_,int p):m(m_),Q(1<<m),poly(p),M(Q,vector<int>(Q)),inv(Q){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){int x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&Q)x^=p;}M[a][b]=z;}for(int a=1;a<Q;a++){for(int b=1;b<Q;b++)if(M[a][b]==1){assert(!inv[a]);inv[a]=b;}assert(inv[a]);}}
 int v(int a,int b){return a*Q+b;}
 int sm(int a,int x){return v(M[a][x/Q],M[a][x%Q]);}
 int det(int x,int y){return M[x/Q][y%Q]^M[x%Q][y/Q];}
 vector<S> reps(){set<S> all;for(int a=1;a<Q;a++)for(int b=a+1;b<Q;b++)for(int c=b+1;c<Q;c++)if(c!=(a^b)){S s{a,b,c,a^b,a^c,b^c,a^b^c};sort(s.begin(),s.end());all.insert(s);}assert(all.size()==size_t((int64_t(Q-1)*(Q-2)*(Q-4))/168));vector<S> R;while(!all.empty()){S s=*all.begin();assert(s[0]==1);R.push_back(s);for(int a=1;a<Q;a++){S t;for(int i=0;i<7;i++)t[i]=M[a][s[i]];sort(t.begin(),t.end());all.erase(t);}}return R;}
 array<int,3> basis(S s){int a=s[1],b=0;for(int c:s)if(c!=1&&c!=a&&c!=(a^1)){b=c;break;}assert(b);return {1,a,b};}
};
int main(int argc,char**argv){int m=argc>1?stoi(argv[1]):6;int p=m==6?0x43:m==7?0x83:m==8?0x11b:0;assert(p);F f(m,p);int Q=f.Q;auto R=f.reps();cerr<<"m="<<m<<" orbit reps="<<R.size()<<"\n";uint64_t totalpairs=0,good2=0,good3=0;int tcount=0,empty=0;for(auto T:R){auto [one,a,b]=f.basis(T);vector<int>X{0,f.v(1,0),f.v(0,1),f.v(a,b)};X={0,X[1],X[2],X[3],X[1]^X[2],X[1]^X[3],X[2]^X[3],X[1]^X[2]^X[3]};for(int i=1;i<8;i++)for(int j=i+1;j<8;j++)assert(f.det(X[i],X[j]));vector<vector<int>> dets(8,vector<int>(Q*Q));for(int i=1;i<8;i++)for(int z=0;z<Q*Q;z++)dets[i][z]=f.det(X[i],z);
 vector<vector<uint8_t>> good(Q,vector<uint8_t>(Q*Q));vector<vector<int>> list(Q);int maxgood=0;for(int u=2;u<Q;u++){vector<vector<uint8_t>> bad(8,vector<uint8_t>(Q));for(int i=1;i<8;i++)for(int x:X)for(int y:X)bad[i][dets[i][x]^f.M[u][dets[i][y]]]=1;for(int z=0;z<Q*Q;z++){bool ok=true;for(int i=1;i<8;i++)if(bad[i][dets[i][z]]){ok=false;break;}if(!ok)continue;good[u][z]=1;bool rep=true;for(int x:X)if((z^x)<z){rep=false;break;}if(rep)list[u].push_back(z);}maxgood=max(maxgood,int(list[u].size()));}
 cerr<<"T "<<++tcount<<" ("<<a<<","<<b<<") max good="<<maxgood<<"\n";if(!maxgood){empty++;continue;}
 for(auto P:R){auto [o,u,v]=f.basis(P);if(list[u].empty()||list[v].empty())continue;
 int pv[8]={0,1,u,1^u,v,1^v,u^v,1^u^v};
 for(int c:list[u])for(int d:list[v]){totalpairs++;int h[8]={0,0,c,c,d,d,c^d,c^d};bool ok=true;for(int i=1;i<8&&ok;i++)for(int j=i+1;j<8;j++){int ratio=f.M[f.inv[pv[i]]][pv[j]];int z=h[j]^f.sm(ratio,h[i]);
 if(!good[ratio][z]){ok=false;break;}}
 if(!ok)continue;good2++;
 for(int x:X){for(int y:X){int C=c^y^f.sm(u,x);for(int z:X){int D=d^z^f.sm(v,x);if(!f.det(C,D)){ok=false;break;}}if(!ok)break;}if(!ok)break;}
 if(ok){good3++;cout<<"WITNESS m="<<m<<" poly="<<p<<" a="<<a<<" b="<<b<<" u="<<u<<" v="<<v<<" c="<<c/Q<<","<<c%Q<<" d="<<d/Q<<","<<d%Q<<"\n";return 0;}
 }
 }
 }
 cout<<"NO WITNESS m="<<m<<" T="<<R.size()<<" empty="<<empty<<" pairs="<<totalpairs<<" all2="<<good2<<" all3="<<good3<<"\n";
}
