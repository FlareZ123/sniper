#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <map>
#include <cassert>
using namespace std;
constexpr int q=17;
int pwr(int a,int n){int s=1;while(n-- >0)s=s*a%q;return s;}
int mod(int a){a%=q;return a<0?a+q:a;}
int inv(int a){assert(mod(a));return pwr(mod(a),15);}
using Point=array<int,2>;using Vec=array<int,9>;
struct Mon{int i,j,par,degree;};
uint64_t encode(const Vec& v,int m){uint64_t a=0;for(int i=0;i<m;i++)a=a*q+v[i];return a;}
int det(Point a,Point b){return mod(a[0]*b[1]-a[1]*b[0]);}
int main(){
 for(int k: {1,3,5,7,9,15}){ // 11,13 by coordinate interchange
   vector<Mon> mon;
   for(int e=2;e<=8;e++)for(int i=0;i<=e;i++){
     int j=e-i, w=i+k*j;
     if(w%8==0)mon.push_back({i,j,(w/8)%2,(e-4)/2}); // for e=2 degree=-1, identically zero
   }
   int m=mon.size();assert(m<=9);
   vector<Point> reps;vector<vector<Point>> orbit;
   bool seen[q][q]={};seen[0][0]=true;
   for(int x=0;x<q;x++)for(int y=0;y<q;y++)if(!seen[x][y]){
      reps.push_back({x,y});vector<Point> o;
      for(int a=0;a<8;a++){int u=x*pwr(3,2*a)%q,v=y*pwr(3,2*k*a)%q;assert(!seen[u][v]);seen[u][v]=true;o.push_back({u,v});}
      orbit.push_back(o);
   }
   assert(reps.size()==36);
   vector<Vec> raw;
   uint64_t pairs=0,low=0;
   for(int a=0;a<36;a++)for(int b=a+1;b<36;b++){
      bool line=true;for(Point p:orbit[a])if(det(reps[a],p))line=false;for(Point p:orbit[b])if(det(reps[a],p))line=false;
      if(line)continue;
      pairs++;
      Vec v{};bool ok=true;
      for(int j=0;j<m;j++){
        auto M=mon[j];v[j]=(pwr(reps[a][0],M.i)*pwr(reps[a][1],M.j)+pwr(reps[b][0],M.i)*pwr(reps[b][1],M.j))%q;
        if(M.degree<0&&v[j])ok=false;
      }
      if(ok){raw.push_back(v);low++;}
   }
   sort(raw.begin(),raw.end());raw.erase(unique(raw.begin(),raw.end()),raw.end());
   vector<Vec> values[9];unordered_set<uint64_t> set[9];
   for(int t=2;t<=8;t++)for(Vec v:raw){
      int f0=mod(t*t*(t*t-1)),f1=mod(t*(t*t-1));
      for(int j=0;j<m;j++)v[j]=v[j]*inv(mon[j].par?f1:f0)%q;
      values[t].push_back(v);set[t].insert(encode(v,m));
   }
   // Lagrange coefficients at t^2 from anchors t=2,3,4.
   int w[9][3]={};for(int t=2;t<=8;t++)for(int a=0;a<3;a++){
      w[t][a]=1;for(int b=0;b<3;b++)if(a!=b)w[t][a]=mod(w[t][a]*mod(t*t-(b+2)*(b+2))*inv((a+2)*(a+2)-(b+2)*(b+2)));
   }
   // Linear interpolation weights at 4^2 from 2^2,3^2.
   int l=mod((16-9)*inv(4-9)),r=mod((16-4)*inv(9-4));
   uint64_t triple=0, survivors=0;
   // Group the third-anchor vectors by all required low coordinates (constant or linear).
   map<uint64_t,vector<const Vec*>> bylow;
   for(const auto& v:values[4]){uint64_t key=0;for(int j=0;j<m;j++)if(mon[j].degree<=1)key=key*q+v[j];bylow[key].push_back(&v);}
   for(const auto& a:values[2])for(const auto& b:values[3]){
      uint64_t key=0;bool ok=true;
      for(int j=0;j<m;j++)if(mon[j].degree<=1){
         if(mon[j].degree<=0&&a[j]!=b[j]){ok=false;break;}
         int want=mon[j].degree<=0?a[j]:(l*a[j]+r*b[j])%q;key=key*q+want;
      }
      if(!ok)continue;
      auto it=bylow.find(key);if(it==bylow.end())continue;
      for(const Vec* cp:it->second){const auto& c=*cp;triple++;
         Vec res[9];res[2]=a;res[3]=b;res[4]=c;bool ok=true;
         for(int t=5;t<=8;t++){
            Vec v{};for(int j=0;j<m;j++)v[j]=(w[t][0]*a[j]+w[t][1]*b[j]+w[t][2]*c[j])%q;
            if(!set[t].count(encode(v,m))){ok=false;break;}res[t]=v;
         }
         if(ok){survivors++;if(survivors<=3){cout<<"profile "<<k<<" ";for(int t=2;t<=8;t++)cout<<encode(res[t],m)<<",";cout<<"\n";}}
      }
   }
   cout<<"k="<<k<<" mon="<<m<<" pairs="<<pairs<<" low="<<low<<" raw_vectors="<<raw.size()<<" triples="<<triple<<" survivors="<<survivors<<"\n";
 }
}
