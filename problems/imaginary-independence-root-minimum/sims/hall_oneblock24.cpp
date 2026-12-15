#define main dag24_main
#include "hall_dag24.cpp"
#undef main
// One full 2x2 SCC and otherwise singleton, no forced rows; q=7.
// Independent row/column permutations inside the complete block and
// automorphisms of the parent DAG eliminate equivalent attachments.
struct Pair {int a,b,un;};
int extra(Base&X,int mask,const vector<Profile>&P,const vector<Conditional>&C,I&gap){if(!mask)return 0;auto G=X.groups(X.n-1);double a=(sqrt(5.)+1)/2;V L=direction(X.target,a);mask=X.bound(mask,P,L,G,gap,true,&C);if(!mask)return 0;
 // Try nearby phases first, then a complete coarse phase grid on both roots.
 double theta=atan2(double(X.target[1])*a-double(X.target[3])*a*a*a,double(X.target[0])-double(X.target[2])*a*a);
 auto test=[&](double r,double t){V v={I(round(1000*cos(t))),I(round(1000*sin(t)*r)),I(round(-1000*cos(t)*r*r)),I(round(-1000*sin(t)*r*r*r))};if(dot(v,X.target)>0)mask=X.bound(mask,P,v,G,gap,true,&C);};
 for(int j=1;j<=16&&mask;j++)for(int s:{-1,1}){if(!mask)break;test(a,theta+s*acos(-1.)*j/32);}
 for(int j=0;j<64&&mask;j++)test((sqrt(5.)-1)/2,acos(-1.)*j/32);return mask;}
vector<array<int,32>> aut(D d,int n){D p{};iota(p.begin(),p.end(),0);vector<array<int,32>> A;do{bool ok=true;for(int i=0;i<n&&ok;i++)for(int j=0;j<n;j++)if(bool(d[i]>>j&1)!=bool(d[p[i]]>>p[j]&1)){ok=false;break;}if(!ok)continue;array<int,32>x{};for(int S=1;S<(1<<n);S++){int b=S&-S;x[S]=x[S^b]|1<<p[__builtin_ctz(b)];}A.push_back(x);}while(next_permutation(p.begin(),p.begin()+n));return A;}
int main(int argc,char**argv){init();assert(argc>=3);if(string(argv[1])=="gen"){auto k=dags(5);ofstream f(argv[2],ios::binary);assert(f);f.write((char*)k.data(),k.size()*sizeof(U));return 0;}assert(argc>=4);int terminal=argc>4?atoi(argv[4]):0;assert(terminal>=0&&terminal<=4);ifstream f(argv[1],ios::binary);assert(f);int lo=atoi(argv[2]),hi=atoi(argv[3]);f.seekg((long long)lo*sizeof(U));int q=7,m=q-2,n=1<<m;auto P=profiles(4);vector<Conditional>C;for(auto&p:P)C.push_back(conditioned(p,5,4));vector<Pair> pairs;for(int a=0;a<n;a++)for(int b=a;b<n;b++)pairs.push_back({a,b,a|b});I total=0,reps=0,gap=INT64_MAX,extraCount=0;array<I,4> open{};array<I,12>stage{};
 for(int i=lo;i<hi;i++){U k;f.read((char*)&k,sizeof(k));assert(f);D d=decode(k,m);auto A=aut(d,m);D rr=d;for(int j=0;j<m;j++)rr[j]|=1<<j;for(int j=0;j<m;j++)for(int z=0;z<m;z++)if(rr[z]>>j&1)rr[z]|=rr[j];int reach[32]{};for(int S=1;S<n;S++){int b=S&-S;reach[S]=reach[S^b]|rr[__builtin_ctz(b)];}
  for(auto a:pairs)for(auto b:pairs){if(a.un&reach[b.un])continue;if(terminal==1&&a.un&&b.un)continue;if(terminal==2&&(!a.un||!b.un||sz[a.un]+sz[b.un]>3))continue;if(terminal==3&&(!a.un||!b.un||sz[a.un]+sz[b.un]!=4))continue;if(terminal==4&&(!a.un||!b.un||sz[a.un]+sz[b.un]!=5))continue;total++;array<int,4> key{a.a,a.b,b.a,b.b};bool canonical=true;for(auto &u:A){array<int,4>x{min(u[a.a],u[a.b]),max(u[a.a],u[a.b]),min(u[b.a],u[b.b]),max(u[b.a],u[b.b])};if(x<key){canonical=false;break;}}if(!canonical)continue;reps++;D e=d;for(int j=0;j<m;j++){e[j]|=1<<j;if(a.a>>j&1)e[j]|=1<<m;if(a.b>>j&1)e[j]|=1<<(m+1);}e[m]=b.a|(3<<m);e[m+1]=b.b|(3<<m);Base X(e,q);int s=0;int mask=X.test(P,gap,s,C);stage[s]++;if(mask){extraCount++;mask=extra(X,mask,P,C,gap);}if(mask){for(int j=0;j<4;j++)if(mask>>j&1)open[j]++;cout<<"OPEN "<<i<<" "<<mask;for(int z=0;z<q;z++)cout<<" "<<e[z];cout<<endl;}}
  if((i-lo+1)%5==0)cerr<<"PROGRESS "<<i+1<<" total="<<total<<" reps="<<reps<<" extra="<<extraCount<<"\n";
 }
 cout<<(terminal==1?"TERMINAL DONE ":terminal==2?"THIN DONE ":terminal==3?"MEDIUM DONE ":terminal==4?"THICK DONE ":"ONEBLOCK DONE ")<<lo<<" "<<hi<<" total="<<total<<" reps="<<reps<<" extra="<<extraCount<<" min="<<gap<<" open";for(auto x:open)cout<<" "<<x;cout<<" stages";for(auto x:stage)cout<<" "<<x;cout<<endl;}
