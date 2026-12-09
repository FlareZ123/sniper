// g++ -O3 -std=c++17 rank4_persistence_agent6.cpp -o check4
// ./check4 8 ; ./check4 9 0 12346 (or split order-nine parents)
#define main persistence_small_main
#include "persistence_small_agent6.cpp"
#undef main
uint64_t total=0,good=0,simple=0,siblings=0,pfive=0,checkedSets=0,greedyTests=0;
void check4(int n,V code){
 ++total;auto a=graph(n,code);int N=1<<n,full=N-1;
 array<U,512> ep{}; array<uint8_t,512> has4{},ind{};
 vector<U> bases;U active=0;
 for(U S=1;S<(U)N;S++){
  int k=pc(S);if(k==1)ep[S]=S;else for(U u=S;u;u&=u-1){U x=u&-u;if(ep[S^x]&a[pos(x)])ep[S]|=x;}
  if(k==4&&ep[S]){bases.push_back(S);has4[S]=1;active|=S;}
  else if(k>4)for(U u=S;u;u&=u-1)if(has4[S^(u&-u)]){has4[S]=1;break;}
 }
 if(bases.empty())return;
 for(U S=1;S<(U)N;S++)if(pc(S)==3){U E=0;for(U u=full^S;u;u&=u-1){U x=u&-u;if(ep[S|x])E|=x;}if(E&&has4[full^E])return;}
 ++good;
 for(U B:bases)for(U s=B;;s=(s-1)&B){ind[s]=1;if(!s)break;}
 // Locate an induced P5 on the active component.
 U p5=0;int cen1=-1,cen2=-1;
 for(U S=active;S;S=(S-1)&active)if(pc(S)==5&&ep[S]){
  int edges=0;bool ok=true;for(U u=S;u;u&=u-1){int d=pc(a[pos(u)]&S);if(d>2){ok=false;break;}edges+=d;}
  if(ok&&edges==8){p5=S;int mid=-1;for(U u=S;u;u&=u-1){int i=pos(u);if(pc(a[i]&S)==2){bool leaves=false;for(U v=a[i]&S;v;v&=v-1)if(pc(a[pos(v)]&S)==1)leaves=true;if(!leaves)mid=i;}}
   req(mid>=0);U c=a[mid]&S;cen1=pos(c);cen2=pos(c&(c-1));break;
  }
 }
 U reps=0;array<U,9> rep{};vector<U> lines;
 if(p5){++pfive;U centers=(1u<<cen1)|(1u<<cen2);req(!(a[cen1]>>cen2&1));U leaves=active^centers,A=0,B=0;
  for(U u=leaves;u;u&=u-1){U b=u&-u;int i=pos(b);req((a[i]&active)!=0&&!(a[i]&leaves));if((a[i]&centers)==(1u<<cen1))A|=b;else if((a[i]&centers)==(1u<<cen2))B|=b;else req((a[i]&centers)==centers);}
  for(U S=1;S<(U)N;S++)if(pc(S)>=5){bool pred=pc(S)==5&&(S&active)==S&&(S&centers)==centers&&pc(S&A)<=1&&pc(S&B)<=1;req(pred==bool(ep[S]));++checkedSets;}return;
 }
 for(U u=active;u;u&=u-1){U bit=u&-u;int i=pos(bit);if(rep[i])continue;rep[i]=bit;reps|=bit;for(U v=u^bit;v;v&=v-1){U bj=v&-v;int j=pos(bj);if(!ind[bit|bj]){req(!rep[j]&&pc(a[i])==1&&a[i]==a[j]);rep[j]=bit;}}}
 if(reps==active)++simple;else ++siblings;
 for(U u=reps;u;u&=u-1){U x=u&-u;for(U v=u^x;v;v&=v-1){U y=v&-v;req(ind[x|y]);U L=x|y;for(U w=reps^(x|y);w;w&=w-1)if(!ind[x|y|(w&-w)])L|=w&-w;bool edgeless=true;for(U w=L;w;w&=w-1)if(a[pos(w)]&L){edgeless=false;break;}if(edgeless&&pc(L)>=3&&find(lines.begin(),lines.end(),L)==lines.end()){for(U w=reps^L;w;w&=w-1)req(pc(L&~a[pos(w)])<=1);lines.push_back(L);}}}
 U exists=0;
 for(U S=1;S<(U)N;S++)if(pc(S)>=4){int t=pc(S);U mapped=0;bool pred=(S&active)==S;for(U u=S;u&&pred;u&=u-1){U b=rep[pos(u)];if(!b||(mapped&b))pred=false;else mapped|=b;}if(pred)pred=has4[mapped];if(pred)for(U L:lines)if(pc(mapped&L)>(t+1)/2){pred=false;break;}req(pred==bool(ep[S]));if(pred)exists|=1u<<t;++checkedSets;}
 // Greedy nonemptiness certificate starting from an arbitrary simplified 4-basis.
 U start=0;for(U b:bases)if((b&reps)==b){start=b;break;}req(start!=0);
 for(int t=4;t<=n;t++){U S=start;while(pc(S)<t){U cand=reps^S;for(U L:lines)if(pc(S&L)==(t+1)/2)cand&=~L;if(!cand)break;S|=cand&-cand;}req((pc(S)==t)==bool(exists>>t&1));++greedyTests;}
}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):8,start=argc>2?atoi(argv[2]):0,stop=argc>3?atoi(argv[3]):12346;req(maxn>=1&&maxn<=9);vector<V> parents={0};array<int,9>counts={0,1,2,4,11,34,156,1044,12346};
 for(int n=1;n<=min(maxn,8);n++){if(n>1)parents=children(n,parents);req(parents.size()==(size_t)counts[n]);for(V code:parents)check4(n,code);cout<<"n="<<n<<" cumulative graphs="<<total<<" good4="<<good<<" simple="<<simple<<" siblings="<<siblings<<" inducedP5="<<pfive<<" supports="<<checkedSets<<" greedy="<<greedyTests<<endl;}
 if(maxn==9){req(start>=0&&start<=stop&&stop<=(int)parents.size());int shift=28;for(int i=start;i<stop;i++)for(U s=0;s<256;s++)check4(9,parents[i]|(V(s)<<shift));cout<<"n=9 parent interval="<<start<<":"<<stop<<" cumulative graphs="<<total<<" good4="<<good<<" simple="<<simple<<" siblings="<<siblings<<" inducedP5="<<pfive<<" supports="<<checkedSets<<" greedy="<<greedyTests<<endl;}
 cout<<"PASS rank-four exact formula and greedy nonemptiness\n";
}
