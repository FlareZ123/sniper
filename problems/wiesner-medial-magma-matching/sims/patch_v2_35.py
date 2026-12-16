from pathlib import Path
s=Path('clique35.cpp').read_text()
s=s.replace('static bool meet(const Bits&a,const Bits&b){','static bool meet3(const Bits&a,const Bits&b,const Bits&c){for(size_t w=0;w<a.size();w++)if(a[w]&b[w]&c[w])return true;return false;}\nstatic bool meet(const Bits&a,const Bits&b){')
s=s.replace('uint64_t limit,nodes=0,rankprune=0','uint64_t limit,nodes=0,prenodes=0,precut=0,rankprune=0')
s=s.replace('vector<H> v;vector<Bits> adj,cheap;', 'vector<H> v;vector<Bits> adj,cheap;array<array<Bits,6>,6> posopts;array<array<Bits,64>,6> pairHall;')
s=s.replace('for(int b=0;b<6;b++)for(int c=0;c<6;c++)if(b!=c){compat', '''for(int b=0;b<6;b++){
   for(int z=0;z<6;z++)posopts[b][z]=Bits(allopts[b].size());for(int u=0;u<64;u++)pairHall[b][u]=Bits(allopts[b].size());
   for(int i=0;i<(int)pat[b].size();i++){for(int z=0;z<6;z++)if(pat[b][i][z]>0)put(posopts[b][z],i);for(int u=0;u<64;u++)if(subset[b][i][u]>=2)put(pairHall[b][u],i);}
  }
  for(int b=0;b<6;b++)for(int c=0;c<6;c++)if(b!=c){compat''')
s=s.replace('if(!ok)continue;v.push_back(x);mask.push_back(move(op));','''if(!ok)continue;
   int su[6]={};for(int b=0;b<6;b++)for(int z=0;z<6;z++)if(x[z]>0&&meet(op[b],posopts[b][z]))su[b]|=1<<z;
   for(int b=0;b<6;b++)if(!su[b])ok=false;
   for(int z=0;z<6;z++){int a=13;for(int b=0;b<6;b++)a+=(su[b]>>z)&1;if(x[z]>a)ok=false;}
   for(int u=1;u<63&&ok;u++){int req=0,av=0;for(int b=0;b<6;b++)req+=(su[b]&~u)==0;for(int z=0;z<6;z++)if(u>>z&1)av+=x[z];if(req>av)ok=false;}
   if(!ok)continue;v.push_back(x);mask.push_back(move(op));''')
s=s.replace('n=v.size();L=(n+63)/64;vector<Bits> old(n,Bits(L));','n=v.size();L=(n+63)/64;vector<int> oldsup(n);for(int i=0;i<n;i++)for(int z=0;z<6;z++)if(v[i][z])oldsup[i]|=1<<z;vector<Bits> old(n,Bits(L));')
s=s.replace('int o=ov(v[i],v[j]);if(o>=1&&o<=9){put(old[i],j);','int o=ov(v[i],v[j]);if(o>=1&&o<=9){int u=oldsup[i]|oldsup[j];for(int b=0;b<6;b++)if(!meet3(mask[i][b],mask[j][b],pairHall[b][u])){ok=false;break;}if(!ok)continue;put(old[i],j);')
s=s.replace('int o=ov(x,q);if(o>=1&&o<=9)put(op[b],j);','int o=ov(x,q);if(o>=1&&o<=9&&ov(x,pat[b][j])>0)put(op[b],j);')
s=s.replace('int count[6][20]={};vector<int>d(n,INF),cand;', '''H allowed;allowed.fill(19);for(int z=0;z<6;z++)for(int x=1;x<20;x++)if(used[z][x]>=nc[z][x]){allowed[z]=x-1;break;}
  int count[6][20]={};vector<int>d(n,INF),cand;''')
s=s.replace('for(int x=1;x<=v[i][z];x++)if(used[z][x]>=nc[z][x]){ok=false;break;}','if(v[i][z]>allowed[z])ok=false;')
# Insert simple prefix-colored graph search before full search.
pos=s.index(' int run(){')
s=s[:pos]+''' bool simple(Bits q,int k,uint64_t &budget,bool&limitHit){
  if(k<=0)return true;if(pop(q)<k)return false;if(k==1)return true;if(!budget){limitHit=true;return true;}budget--;prenodes++;
  vector<int> vs,bounds;auto rem=q;int c=0;
  while(nonempty(rem)){auto avail=rem;++c;for(int w=0;w<L;w++)while(avail[w]){int i=64*w+__builtin_ctzll(avail[w]);vs.push_back(i);bounds.push_back(c);clear(rem,i);clear(avail,i);for(int j=w;j<L;j++)avail[j]&=~adj[i][j];}}
  for(int j=(int)vs.size()-1;j>=0;j--){if(bounds[j]<k)return false;int i=vs[j];clear(q,i);auto qq=q;intersect(qq,adj[i]);if(simple(move(qq),k-1,budget,limitHit))return true;}return false;
 }
 bool pretest(int u,int need,uint64_t budget){
  Bits q(L);for(int i=0;i<n;i++)if((supports[i]&u)==u)put(q,i);if(pop(q)<need)return false;
  // Use any maximum-pivot anchor; only permutations preserving u and pivot.
  int p=pivot;if(u&&!(u>>p&1))p=__builtin_ctz((unsigned)u);
  for(int i:elems(q)){
   bool anchor=true;for(int a=1;a<6;a++)if(a!=p)for(int b=a+1;b<6;b++)if(b!=p&&e[a]==e[b]&&((u>>a)&1)==((u>>b)&1)&&v[i][a]>v[i][b])anchor=false;
   if(!anchor)continue;auto qq=q;intersect(qq,adj[i]);for(int j:elems(qq))if(v[j][p]>v[i][p])clear(qq,j);bool hit=false;
   if(simple(move(qq),need-1,budget,hit)){if(hit)precut++;return true;}
  }return false;
 }
 bool forced(){
  vector<array<int,3>> tests;for(int u=0;u<64;u++){
   int k=13;for(int z=0;z<6;z++)if(u>>z&1)k-=e[z];if(k<5)continue;
   bool canon=true;for(int a=1;a<6;a++)for(int b=a+1;b<6;b++)if(e[a]==e[b]&&((u>>a)&1)<((u>>b)&1))canon=false;if(!canon)continue;
   int num=0;for(int i=0;i<n;i++)num+=(supports[i]&u)==u;tests.push_back({num*100/k,u,k});
  }sort(tests.begin(),tests.end());for(auto t:tests)if(!pretest(t[1],t[2],200000)){cerr<<"PRETEST_NO mask="<<t[1]<<" need="<<t[2]<<" nodes="<<prenodes<<endl;return false;}return true;
 }
''' +s[pos:]
s=s.replace('int run(){int M=arc(allopts);','int run(){if(!forced())return 0;int M=arc(allopts);')
s=s.replace('<<" nodes="<<s.nodes<<" rank="','<<" nodes="<<s.nodes<<" prenodes="<<s.prenodes<<" precut="<<s.precut<<" rank="')
# More efficient global branch ordering: no mix of separate mandatory class groups needed for correctness; keep old ordering.
Path('clique35v2.cpp').write_text(s)
