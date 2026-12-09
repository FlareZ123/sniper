#include <algorithm>
#include <array>
#include <iostream>
#include <vector>
using namespace std;
using P=pair<int,int>;
struct Root {int a,b;};
// Scalar full collision identity; input roots and disjoint split on independent locations.
bool full(int n, const vector<int>&pos,const vector<Root>&roots,int part,const vector<int>&w){
    P a[8],b[8],terms[64];int na=0,nb=0,m=0;
    for(int i=0;i<(int)pos.size();i++){
        int v=w[roots[i].a]-w[roots[i].b];if(!v)continue;
        if(part>>i&1){a[na++]={pos[i],v};a[na++]={n-pos[i],-v};}
        else{b[nb++]={pos[i],v};b[nb++]={n-pos[i],-v};}
    }
    if(!na||!nb)return true;
    sort(a,a+na);sort(b,b+nb);
    for(int i=0;i<na;i++)for(int j=0;j<nb;j++)terms[m++]={a[i].first+b[j].first,a[i].second*b[j].second};
    int i=0,j=0,G=0,H=0;
    while(i<na||j<nb){int t,c;
        if(j==nb||(i<na&&a[i].first<b[j].first)){t=a[i].first;c=a[i].second*H;G+=a[i++].second;}
        else{t=b[j].first;c=b[j].second*G;H+=b[j++].second;}
        if(c){terms[m++]={t,-c};terms[m++]={t+n,c};}
    }
    sort(terms,terms+m);int s=0;for(int k=0;k<m;k++){s+=terms[k].second;if(k==m-1||terms[k].first!=terms[k+1].first){if(s)return false;}}
    return true;
}
bool equal(Root a,Root b){return a.a==b.a&&a.b==b.b;}
bool predicted(int n,const vector<int>&p,const vector<Root>&r){if(n%3||p.size()!=4)return false;int m=n/3,b=p[0];return p[1]==m-b&&p[2]==m&&p[3]==m+b&&equal(r[0],r[3])&&r[0].a==r[1].b&&r[0].b==r[1].a;}
int main(){long long total=0,splits=0,amb=0;
 for(int q:{3,4}){vector<Root> alphabet;for(int a=0;a<q;a++)for(int b=0;b<q;b++)if(a!=b)alphabet.push_back({a,b});vector<int>generic(q);for(int i=0,v=1;i<q;i++,v*=3)generic[i]=v;
  vector<vector<int>> test;for(int i=0;i<q;i++){vector<int>w(q);w[i]=1;test.push_back(w);for(int j=i+1;j<q;j++){w[j]=1;test.push_back(w);w[j]=0;}}
  for(int n=3;n<=(q==3?18:12);n++){int d=(n-1)/2,count=0;
   for(int k=2;k<=min(4,d);k++){vector<int>p(k);for(int i=0;i<k;i++)p[i]=i+1;while(true){long long configs=1;for(int i=0;i<k;i++)configs*=alphabet.size();for(long long code=0;code<configs;code++){auto x=code;vector<Root>r(k);for(int i=0;i<k;i++){r[i]=alphabet[x%alphabet.size()];x/=alphabet.size();}bool yes=false;total++;
       for(int part=1;part<(1<<k)-1;part+=2){splits++;if(!full(n,p,r,part,generic))continue;bool good=true;for(auto&w:test)if(!full(n,p,r,part,w)){good=false;break;}if(good){yes=true;break;}}
       if(yes!=predicted(n,p,r)){cerr<<"mismatch "<<q<<" "<<n<<" "<<k<<endl;return 1;}if(yes){count++;amb++;}
     }int i=k-1;while(i>=0&&p[i]==d-k+i+1)i--;if(i<0)break;p[i]++;for(int j=i+1;j<k;j++)p[j]=p[j-1]+1;}}
   int expected=n%3==0?(n/3-1)/2*alphabet.size()*alphabet.size():0;if(count!=expected){cerr<<"count mismatch"<<endl;return 1;}if(count)cout<<q<<" "<<n<<" ambiguous profiles="<<count<<endl;
  }
 }cout<<"PASS profiles="<<total<<" splits="<<splits<<" ambiguous="<<amb<<endl;
}
