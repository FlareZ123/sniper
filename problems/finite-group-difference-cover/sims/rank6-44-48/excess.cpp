// Enumerate all full-affine-rank projected excess arrays of mass16 with the restricted Walsh spectrum.
#include <bits/stdc++.h>
using namespace std;
void fwht(vector<int>&a){for(int s=1;s<(int)a.size();s*=2)for(int j=0;j<(int)a.size();j+=2*s)for(int i=0;i<s;i++){int x=a[j+i],y=a[j+s+i];a[j+i]=x+y;a[j+s+i]=x-y;}}
int brank(vector<int> a){int r=0;for(int v=1;v<32;v*=2){int i=r;while(i<(int)a.size()&&!(a[i]&v))i++;if(i==(int)a.size())continue;swap(a[r],a[i]);for(int j=r+1;j<(int)a.size();j++)if(a[j]&v)a[j]^=a[r];r++;}return r;}
int main(){
 const map<int,int> expected={{1,1},{2,3},{4,23},{8,471},{16,21509}};
 for(int d:{1,2,4,8,16}){
  vector<int> f(d);f[0]=16;int tot=0;ofstream out("F44_d"+to_string(d)+".txt");
  function<void(int)> go=[&](int h){
   if(h==d){
    auto x=f;fwht(x);for(int&v:x){if(v<0||v%d)return;v/=d;}
    vector<int> pts;for(int i=0;i<d;i++)if(x[i])pts.push_back(i);
    for(int i=(int)pts.size()-1;i>=0;i--)pts[i]^=pts[0];
    if((1<<brank(pts))!=d)return;
    tot++;for(int v:x)out<<v<<" ";out<<"\n";return;
   }
   for(int z:{-8,0,8}){f[h]=z;go(h+1);}
  };go(1);cout<<"LOW "<<d<<" "<<tot<<endl;assert(tot==expected.at(d));
 }
}
