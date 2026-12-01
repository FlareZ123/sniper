#define main width_three_frontier_original
#include "width-three-frontier-agent4.cpp"
#undef main
#include <set>
#include <functional>
bool finiteok(const string&s){Check c(s);return !c.bad(0);}
bool pairgood(const string&a,const string&b){return finiteok(a+b)&&finiteok(b+a)&&finiteok(a+b+a)&&finiteok(b+a+b);}
int main(){
 for(int t=1;t<=3;t++){
  vector<string> canon;string s;
  function<void(int,int)> go=[&](int n,int used){
   if(n==3*t){canon.push_back(s);return;}
   for(int x=0;x<min(5,used+1);x++){
    if(n>=3&&s[n-3]=='0'+x)continue;if(n%3&&s[n-1]=='0'+x)continue;
    s+='0'+x;if(finiteok(s))go(n+1,max(used,x+1));s.pop_back();}
  };go(0,0);
  set<string> full;for(string w:canon){array<int,5> p{0,1,2,3,4};do{string q=w;for(char&c:q)c='0'+p[c-'0'];full.insert(q);}while(next_permutation(p.begin(),p.end()));}
  const int cs[]={0,2,16,179},fs[]={0,80,1920,21480};assert(canon.size()==cs[t]&&full.size()==fs[t]);
  int triples=0;
  for(auto&a:canon){vector<string>b;for(auto&c:full)if(c!=a&&pairgood(a,c))b.push_back(c);
   for(int i=0;i<(int)b.size();i++)for(int j=i+1;j<(int)b.size();j++)if(pairgood(b[i],b[j]))++triples;}
  cout<<"t="<<t<<" canonical="<<canon.size()<<" actual="<<full.size()<<" compatible triples="<<triples<<"\n";assert(triples==0);
 }
}
