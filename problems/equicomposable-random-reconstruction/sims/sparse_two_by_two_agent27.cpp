#include <algorithm>
#include <array>
#include <iostream>
#include <vector>
using namespace std;
using P=pair<int,int>;
struct F {int a,b,sign;};
// Return whether exact S(G odot H)=GH, by gh=(1-z^n)(1-z)(G odot H).
bool full(int n,F g,F h){
    P aa[4]={{g.a,1},{g.b,g.sign},{n-g.b,-g.sign},{n-g.a,-1}};
    P bb[4]={{h.a,1},{h.b,h.sign},{n-h.b,-h.sign},{n-h.a,-1}};
    P terms[32];int m=0;
    for(auto x:aa)for(auto y:bb)terms[m++]={x.first+y.first,x.second*y.second};
    int i=0,j=0,G=0,H=0;
    while(i<4||j<4){
      int t,c;
      if(j==4||(i<4&&aa[i].first<bb[j].first)){t=aa[i].first;c=aa[i].second*H;G+=aa[i++].second;}
      else{t=bb[j].first;c=bb[j].second*G;H+=bb[j++].second;}
      if(c){terms[m++]={t,-c};terms[m++]={t+n,c};}
    }
    sort(terms,terms+m);int s=0;for(int k=0;k<m;k++){s+=terms[k].second;if(k==m-1||terms[k].first!=terms[k+1].first){if(s)return false;}}
    return true;
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):50;long long total=0;for(int n=9;n<=N;n++){
  int d=(n-1)/2, count=0;vector<array<int,6>> ex;
  for(int a=1;a<=d;a++)for(int b=a+1;b<=d;b++)for(int c=b+1;c<=d;c++)for(int e=c+1;e<=d;e++){
    int v[4]={a,b,c,e};for(int p=1;p<4;p++){
      int j=-1,k=-1;for(int q=1;q<4;q++)if(q!=p){if(j==-1)j=q;else k=q;}
      for(int s:{-1,1})for(int t:{-1,1}){total++;if(full(n,{v[0],v[p],s},{v[j],v[k],t})){count++;if(ex.size()<12)ex.push_back({v[0],v[p],s,v[j],v[k],t});}}
    }
  }
  if(count){cout<<n<<" count="<<count<<" examples ";for(auto x:ex){for(auto t:x)cout<<t<<",";cout<<"; ";}cout<<endl;}
 }cout<<"total="<<total<<endl;}
