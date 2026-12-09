// Local split-graph feasibility for r=11, c=3,4,5 crossings. Normalize weighted crossing profiles.
#include <array>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr int P=17;int pw[P][12];
using Profile=array<unsigned char,P>;
set<Profile> seen;map<pair<int,int>,long long> all,split,feas,para,hyp;map<pair<int,int>,set<vector<int>>> types;
// Test subset relation sum D(s)L(s) s^a=0 (a=0..4). If L has root in exclusive set,
// that point may be assigned to either branch. Require >=6 off-intersection pts each.
// Existence of nonzero (alpha,beta) for L=alpha+beta*s.
bool splitcheck(const Profile &f){vector<int> pts;int D[P]{};for(int s=0;s<P;s++)if(!f[s]){pts.push_back(s);int d=1;for(int t=0;t<P;t++)if(f[t])d=d*pw[(s-t+P)%P][f[t]]%P;D[s]=d;}
 int n=pts.size();array<int,6> a{};int prev=0;
 // enumerate subsets by Gray code; select one partition orientation by first point excluded.
 for(int i=1;i<(1<<(n-1));i++){
 int g=i^(i>>1),d=g^prev,j=__builtin_ctz((unsigned)d)+1,s=pts[j],sg=(g&d)?1:-1;prev=g;
 for(int k=0;k<6;k++)a[k]=(a[k]+P+sg*D[s]*pw[s][k]%P)%P;
 int size=__builtin_popcount((unsigned)g);if(size<6||n-size<6)continue;
 int l=-1;for(int k=0;k<5;k++)if(a[k+1]){l=k;break;}
 if(l<0){if(all_of(a.begin(),a.begin()+5,[](int x){return x==0;}))return true;
 int root=0;int idx=find(pts.begin(),pts.end(),root)-pts.begin();if(idx<n){bool in=idx>0&&(g>>(idx-1)&1);if(size-in<6||n-size-!in<6)continue;}return true;
 }
 if(all_of(a.begin(),a.begin()+5,[](int x){return x==0;}))return true;
 int k0=-1;for(int k=0;k<5;k++)if(a[k]){k0=k;break;}
 if(k0<0)continue;int aa=a[k0],bb=a[k0+1];bool ok=true;for(int k=0;k<5;k++)if((a[k]*bb-a[k+1]*aa)%P){ok=false;break;}if(!ok)continue;
 int root=0;while(root*aa%P!=bb)root++;int idx=find(pts.begin(),pts.end(),root)-pts.begin();if(idx<n){bool in=idx>0&&(g>>(idx-1)&1);if(size-in<6||n-size-!in<6)continue;}return true;
 }
 return false;
}
void run(Profile f){if(seen.count(f))return;int c=0,d=0,m=0;vector<int> mult;for(int i:f)if(i){c++;d+=i;m=max(m,i);mult.push_back(i);}for(int a=1;a<P;a++)for(int b=0;b<P;b++){Profile v{};for(int s=0;s<P;s++)v[(a*s+b)%P]=f[s];seen.insert(v);}all[{c,d}]++;bool pa=d<=5,hy=m>=6,sp=splitcheck(f);if(pa)para[{c,d}]++;if(hy)hyp[{c,d}]++;if(sp)split[{c,d}]++;if(pa||hy||sp){feas[{c,d}]++;sort(mult.begin(),mult.end());types[{c,d}].insert(mult);}
}
void rec(Profile& f,const vector<int>& root,int i,int left){if(i==(int)root.size()){run(f);return;}for(int k=1;k<=left-((int)root.size()-i-1);k++){f[root[i]]=k;rec(f,root,i+1,left-k);}f[root[i]]=0;}
void positions(vector<int>& v,int c,int pos){if((int)v.size()==c){Profile f{};rec(f,v,0,10);return;}for(int x=pos;x<=P-(c-(int)v.size());x++){v.push_back(x);positions(v,c,x+1);v.pop_back();}}
int main(){for(int s=0;s<P;s++){pw[s][0]=1;for(int k=1;k<12;k++)pw[s][k]=pw[s][k-1]*s%P;}
 for(int c=3;c<=5;c++){vector<int> r={0,1};positions(r,c,2);}
 for(auto [k,v]:all){auto [c,d]=k;cout<<"c "<<c<<" d "<<d<<" orbits "<<v<<" split "<<split[k]<<" par "<<para[k]<<" hyp "<<hyp[k]<<" feasible "<<feas[k]<<" types";for(auto a:types[k]){cout<<" [";for(int m:a)cout<<m;cout<<"]";}cout<<'\n';}
 return 0;
}
