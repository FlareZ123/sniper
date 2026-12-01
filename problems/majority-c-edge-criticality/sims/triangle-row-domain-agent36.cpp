// Extend the exact scenario index and graph tests in the prefix certificate.
#define main prefix_main
#include "triangle-pattern-prefix-agent36.cpp"
#undef main
struct CSP:Search {
 using Search::Search;
 using Domains=array<vector<int>,MAXS>;
 long long nodes=0;
 bool filter(const Index &idx,Domains &D,bool &changed){
  if(!idx.words)return false;
  vector<uint64_t> poss(idx.words,~0ull);
  array<int,MAXS> ord{};iota(ord.begin(),ord.begin()+s,0);sort(ord.begin(),ord.begin()+s,[&](int a,int b){return D[a].size()<D[b].size();});
  for(int z=0;z<s;z++){
   int v=ord[z];bool any=false;
   for(int i=0;i<idx.words;i++)if(poss[i]){
    uint64_t x=0;for(int a:D[v]){x|=idx.lut[v][a*idx.words+i];if((x&poss[i])==poss[i])break;}
    poss[i]&=x;any|=poss[i]!=0;
   }
   if(!any)return false;
  }
  for(int v=0;v<s;v++){
   auto &dd=D[v];int old=dd.size();
   dd.erase(remove_if(dd.begin(),dd.end(),[&](int a){for(int i=0;i<idx.words;i++)if(poss[i]&idx.lut[v][a*idx.words+i])return false;return true;}),dd.end());
   if(dd.empty())return false;changed|=(int)dd.size()!=old;
  }
  return true;
 }
 bool universal(const Index &idx,const Domains &D){
  if(!idx.words)return false;
  vector<uint64_t> poss(idx.words,~0ull);
  for(int v=0;v<s;v++){
   bool any=false;for(int i=0;i<idx.words;i++)if(poss[i]){uint64_t x=poss[i];for(int a:D[v]){x&=idx.lut[v][a*idx.words+i];if(!x)break;}poss[i]=x;any|=x!=0;}if(!any)return false;
  }return true;
 }
 bool propagate(Domains &D,int m){
  bool changed=true;
  while(changed){changed=false;
   array<int,MAXS> req{},can{},odd{},not2{};
   for(int v=0;v<s;v++){
    if(D[v].empty())return false;req[v]=full;for(int a:D[v]){req[v]&=a;can[v]|=a;int deg=inc[v]+__builtin_popcount((unsigned)a);if(deg%2)odd[v]|=a;if(deg!=2)not2[v]|=a;}
   }
   for(int v=0;v+1<s;v++)if(masks[v]==masks[v+1]){
    int b=~((1<<v)|(1<<(v+1)));int mn=full,mx=0;for(int a:D[v])mn=min(mn,a&b);for(int a:D[v+1])mx=max(mx,a&b);
    int old=D[v].size();D[v].erase(remove_if(D[v].begin(),D[v].end(),[&](int a){return (a&b)>mx;}),D[v].end());changed|=(int)D[v].size()!=old;
    old=D[v+1].size();D[v+1].erase(remove_if(D[v+1].begin(),D[v+1].end(),[&](int a){return (a&b)<mn;}),D[v+1].end());changed|=(int)D[v+1].size()!=old;
   }
   for(int v=0;v<s;v++){
    int r=0,c=0,o=0,t=0;for(int w=0;w<s;w++){if(req[w]>>v&1)r|=1<<w;if(can[w]>>v&1)c|=1<<w;if(odd[w]>>v&1)o|=1<<w;if(not2[w]>>v&1)t|=1<<w;}
    int old=D[v].size();D[v].erase(remove_if(D[v].begin(),D[v].end(),[&](int a){int deg=inc[v]+__builtin_popcount((unsigned)a);return (a&r)!=r||(a&~c)||(deg==2&&(a&~o))||(deg==4&&(a&~t));}),D[v].end());if(D[v].empty())return false;changed|=(int)D[v].size()!=old;
   }
   for(int w:order[m])if(!filter(improved[m][w],D,changed))return false;
   if(!filter(original[m],D,changed))return false;
   if(universal(bad[m],D))return false;
   for(int k=m+1;k<=s/2+1;k++)if(universal(original[k],D))return false;
  }
  return true;
 }
 void solve(Domains D,int m){
  nodes++;if(!propagate(D,m)){pruned++;return;}
  int v=-1;for(int w=0;w<s;w++)if(D[w].size()>1&&(v<0||D[w].size()<D[v].size()))v=w;
  if(v<0){for(int w=0;w<s;w++){adj[w]=D[w][0];d[w]=inc[w]+__builtin_popcount((unsigned)adj[w]);}test();return;}
  auto rows=D[v];for(int a:rows){D[v]={a};solve(D,m);}
 }
 void csp(){Domains D;for(int v=0;v<s;v++)for(int a=0;a<=full;a++)if(!(a>>v&1)&&inc[v]+__builtin_popcount((unsigned)a)<=4&&inc[v]+__builtin_popcount((unsigned)a)>0)D[v].push_back(a);for(int m=2;m<=maxM;m++)solve(D,m);}
};
int main(int argc,char**argv){
 int s=atoi(argv[1]);assert(s>=6&&s<=MAXS);string line;long long G=0,S=0,P=0,C=0,N=0;int t=0;
 while(getline(cin,line)){
  if(line.empty())continue;vector<int>a;int p,x;stringstream in(line);in>>p;while(in>>x)a.push_back(x);CSP z(s,p,a);z.csp();G+=z.graphs;S+=z.structural;P+=z.portpass;C+=z.critical;N+=z.nodes;
  cerr<<"pattern="<<++t<<" p="<<p<<" masks="<<a.size()<<" graphs="<<z.graphs<<" structural="<<z.structural<<" nodes="<<z.nodes<<" pruned="<<z.pruned<<" survivors="<<z.portpass<<" critical="<<z.critical<<endl;
 }cerr<<"TOTAL s="<<s<<" patterns="<<t<<" graphs="<<G<<" structural="<<S<<" nodes="<<N<<" survivors="<<P<<" critical="<<C<<endl;
}
