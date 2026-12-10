from pathlib import Path
s=Path('clique35v2.cpp').read_text()
s=s.replace('bool pretest(int u,int need,uint64_t budget){','bool pretest(int u,int need,uint64_t budget,int maxzero=0){')
s=s.replace('if((supports[i]&u)==u)put(q,i);','if(__builtin_popcount((unsigned)(u&~supports[i]))<=maxzero)put(q,i);')
a=s.index(' bool forced(){');b=s.index(' int run(){',a)
s=s[:a]+''' bool forced(){
  vector<array<int,4>> tests;for(int u=0;u<64;u++){
   int B=0;for(int z=0;z<6;z++)if(u>>z&1)B+=e[z];
   bool canon=true;for(int a=1;a<6;a++)for(int b=a+1;b<6;b++)if(e[a]==e[b]&&((u>>a)&1)<((u>>b)&1))canon=false;if(!canon)continue;
   int sz=__builtin_popcount((unsigned)u);
   for(int t=0;t<max(1,sz);t++){
    int k=13-B/(t+1);if(k<5)continue;
    int num=0;for(int i=0;i<n;i++)num+=__builtin_popcount((unsigned)(u&~supports[i]))<=t;tests.push_back({num*100/k,u,k,t});
   }
  }sort(tests.begin(),tests.end());for(auto t:tests)if(!pretest(t[1],t[2],200000,t[3])){cerr<<"PRETEST_NO mask="<<t[1]<<" need="<<t[2]<<" maxzero="<<t[3]<<" nodes="<<prenodes<<endl;return false;}return true;
 }
'''+s[b:]
Path('clique35v3.cpp').write_text(s)
